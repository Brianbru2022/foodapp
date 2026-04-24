from difflib import SequenceMatcher
import logging
from uuid import uuid4

from app.schemas.analyze import FoodCandidate, GeminiFoodHint
from app.schemas.common import BrandedVsGeneric, MatchExactness, SourceType
from app.schemas.food_profiles import ResolvedFoodProfile
from app.services.food_resolution.alias_normalizer import normalise_text, tokenize
from app.services.food_resolution.confirmed_cache import (
    get_confirmed_candidates,
    register_confirmed_profiles,
)
from app.services.food_resolution.candidate_registry import register_profiles
from app.services.food_resolution.gemini_grounded import build_gemini_grounded_candidate
from app.services.food_resolution.portion_resolver import choose_portion_options
from app.services.openfoodfacts.client import (
    OpenFoodFactsClient,
    is_exact_openfoodfacts_match,
    openfoodfacts_candidate_from_product,
)
from app.services.gemini.client import GeminiClient

logger = logging.getLogger(__name__)


def _score_alias_match(
    hint: GeminiFoodHint,
    profile: ResolvedFoodProfile,
    original_input: str,
) -> tuple[float, str, list[str]]:
    candidate_strings = [hint.label, *hint.aliases, original_input]
    profile_aliases = [profile.display_name, profile.canonical_name, *profile.uk_food_aliases]
    original_tokens = set(tokenize(original_input))
    hint_tokens = set(tokenize(" ".join(candidate_strings)))
    best_score = 0.0
    best_alias = profile.display_name
    reasons: list[str] = []

    for alias in profile_aliases:
        alias_tokens = set(tokenize(alias))
        if not alias_tokens:
            continue
        overlap = len(hint_tokens & alias_tokens)
        partial = overlap / len(alias_tokens)
        text_bonus = 0.15 if normalise_text(alias) in normalise_text(original_input) else 0.0
        profile_bonus = 0.1 if alias_tokens & original_tokens else 0.0
        score = min(1.0, partial + text_bonus + profile_bonus)
        if score > best_score:
            best_score = score
            best_alias = alias

    if best_score > 0:
        reasons.append(f"Matched to UK food alias '{best_alias}'.")
    if hint.notes:
        reasons.extend(hint.notes[:2])
    if best_score == 0:
        best_fuzzy_score = 0.0
        for alias in profile_aliases:
            fuzzy = SequenceMatcher(
                None,
                normalise_text(" ".join(candidate_strings)),
                normalise_text(alias),
            ).ratio()
            if fuzzy > best_fuzzy_score:
                best_fuzzy_score = fuzzy
                best_alias = alias
        if best_fuzzy_score >= 0.48:
            best_score = round(best_fuzzy_score * 0.55, 3)
            reasons.append(f"Closest UK wording looked like '{best_alias}'.")
    return best_score, best_alias, reasons


def _resolve_internal_candidates(
    hints: list[GeminiFoodHint],
    profiles: list[ResolvedFoodProfile],
    original_input: str,
) -> list[FoodCandidate]:
    candidates: list[FoodCandidate] = []

    for hint in hints:
        scored_profiles: list[tuple[float, str, list[str], ResolvedFoodProfile]] = []
        for profile in profiles:
            score, matched_alias, reasons = _score_alias_match(hint, profile, original_input)
            if score > 0:
                combined_score = round((score * 0.7) + (hint.confidence * 0.3), 3)
                scored_profiles.append((combined_score, matched_alias, reasons, profile))

        scored_profiles.sort(key=lambda item: item[0], reverse=True)
        for combined_score, matched_alias, reasons, profile in scored_profiles[:3]:
            candidates.append(
                FoodCandidate(
                    candidate_id=str(uuid4()),
                    profile_id=profile.profile_id,
                    display_name=profile.display_name,
                    matched_alias=matched_alias,
                    source_type=SourceType.INTERNAL_PROFILE,
                    branded_vs_generic=BrandedVsGeneric.GENERIC,
                    matched_brand_name=None,
                    confidence=min(0.99, combined_score),
                    requires_confirmation=True,
                    portion_options=choose_portion_options(profile, hint.likely_portion_labels),
                    match_reasons=reasons,
                )
            )

    deduped: dict[str, FoodCandidate] = {}
    for candidate in sorted(candidates, key=lambda item: item.confidence, reverse=True):
        deduped.setdefault(candidate.profile_id, candidate)
    return list(deduped.values())[:5]


async def resolve_candidates(
    hints: list[GeminiFoodHint],
    profiles: list[ResolvedFoodProfile],
    original_input: str,
) -> list[FoodCandidate]:
    branded_query = any(_should_try_branded_resolution(hint, original_input) for hint in hints)
    logger.info(
        "Resolution start: query=%r branded_query=%s hint_count=%s",
        original_input,
        branded_query,
        len(hints),
    )
    cached_candidates = get_confirmed_candidates(original_input)
    branded_candidates: list[FoodCandidate] = []
    gemini_grounded_candidates: list[FoodCandidate] = []
    gemini_grounded_profiles: list[ResolvedFoodProfile] = []
    internal_candidates: list[FoodCandidate] = []
    discarded_by_validation: list[str] = []
    discarded_by_ranking: list[str] = []
    off_client = OpenFoodFactsClient()
    gemini_client = GeminiClient()

    if branded_query:
        logger.info(
            "Branded diagnostics: cached_confirmed=%s",
            len(cached_candidates),
        )

    for hint in hints:
        hint_is_branded = _should_try_branded_resolution(hint, original_input)
        logger.info(
            "Hint classification: label=%r brand=%r likely_branded=%s branded_resolution=%s confidence=%.3f",
            hint.label,
            hint.brand_name,
            hint.likely_branded,
            hint_is_branded,
            hint.confidence,
        )
        resolved_branded = False
        if not hint_is_branded:
            if _should_use_internal_profile(hint, profiles, original_input):
                internal_candidates.extend(
                    _resolve_internal_candidates([hint], profiles, original_input)
                )
            else:
                candidate, profile = build_gemini_grounded_candidate(
                    hint=hint,
                    original_input=original_input,
                )
                gemini_grounded_candidates.append(candidate)
                gemini_grounded_profiles.append(profile)
            continue

        lookup = await gemini_client.lookup_branded_product(
            user_text=original_input,
            hint=hint,
        )
        logger.info(
            "Branded diagnostics: gemini_retrieval_attempted=yes grounding_used=%s source_url_returned=%s",
            "yes",
            "yes" if lookup is not None and lookup.source_url else "no",
        )
        if lookup is not None and lookup.source_url and lookup.source_type.value in {
            "supplier",
            "manufacturer",
            "retailer",
        }:
            candidate, profile = build_gemini_grounded_candidate(
                hint=hint,
                original_input=original_input,
                lookup=lookup,
            )
            gemini_grounded_candidates.append(candidate)
            gemini_grounded_profiles.append(profile)
            logger.info(
                "Branded diagnostics: accepted official Gemini candidate label=%r source_type=%s exactness=%s confidence=%.3f",
                candidate.display_name,
                candidate.source_detail_type,
                candidate.exactness,
                candidate.confidence,
            )
            continue
        if lookup is not None:
            discarded_by_validation.append(
                f"Gemini branded lookup was not an official source: source_type={lookup.source_type} source_url={lookup.source_url!r}"
            )

        try:
            products = await off_client.search_products(
                hint.label,
                brand_name=hint.brand_name,
                limit=4,
            )
        except Exception:
            products = []

        accepted_openfoodfacts = 0
        for product in products:
            if not is_exact_openfoodfacts_match(
                product=product,
                hint=hint,
                original_input=original_input,
            ):
                discarded_by_ranking.append(
                    f"OpenFoodFacts candidate discarded because it was not exact: {product.display_name}"
                )
                continue
            candidate = openfoodfacts_candidate_from_product(
                product=product,
                hint=hint,
                original_input=original_input,
            )
            if candidate is not None and candidate.exactness == MatchExactness.EXACT:
                branded_candidates.append(candidate)
                resolved_branded = True
                accepted_openfoodfacts += 1
            elif candidate is None:
                discarded_by_validation.append(
                    f"OpenFoodFacts candidate rejected by schema/score filter: {product.display_name}"
                )
        if branded_query:
            logger.info(
                "Branded diagnostics: openfoodfacts_exact_candidates=%s",
                accepted_openfoodfacts,
            )

        if resolved_branded:
            continue

        if lookup is not None:
            candidate, profile = build_gemini_grounded_candidate(
                hint=hint,
                original_input=original_input,
                lookup=lookup,
            )
            gemini_grounded_candidates.append(candidate)
            gemini_grounded_profiles.append(profile)
            logger.info(
                "Branded diagnostics: accepted Gemini-grounded candidate label=%r exactness=%s confidence=%.3f",
                candidate.display_name,
                candidate.exactness,
                candidate.confidence,
            )
            continue

        if _should_use_internal_profile(hint, profiles, original_input):
            internal_candidates.extend(
                _resolve_internal_candidates([hint], profiles, original_input)
            )
            logger.info(
                "Branded diagnostics: internal generic candidate path used for label=%r",
                hint.label,
            )
        else:
            candidate, profile = build_gemini_grounded_candidate(
                hint=hint,
                original_input=original_input,
            )
            gemini_grounded_candidates.append(candidate)
            gemini_grounded_profiles.append(profile)
            logger.info(
                "Branded diagnostics: fallback Gemini-grounded candidate retained label=%r",
                candidate.display_name,
            )

    register_profiles(gemini_grounded_profiles)
    register_confirmed_profiles(gemini_grounded_profiles)
    combined_candidates = (
        cached_candidates + branded_candidates + gemini_grounded_candidates + internal_candidates
    )
    deduped: dict[str, FoodCandidate] = {}
    for candidate in sorted(
        combined_candidates,
        key=lambda item: _candidate_sort_key(item),
        reverse=True,
    ):
        deduped.setdefault(candidate.profile_id, candidate)
    resolved = list(deduped.values())[:5]
    for candidate in sorted(
        combined_candidates,
        key=lambda item: _candidate_sort_key(item),
        reverse=True,
    )[5:]:
        discarded_by_ranking.append(
            f"{candidate.display_name} dropped after ranking: source={candidate.source_type} exactness={candidate.exactness} confidence={candidate.confidence:.3f}"
        )
    if branded_query:
        logger.info(
            "Branded diagnostics: branded_candidates_returned=%s discarded_by_validation=%s discarded_by_ranking=%s final_candidates=%s",
            len(branded_candidates) + len(gemini_grounded_candidates),
            len(discarded_by_validation),
            len(discarded_by_ranking),
            [
                {
                    "display_name": candidate.display_name,
                    "source_type": candidate.source_type,
                    "exactness": candidate.exactness,
                    "confidence": candidate.confidence,
                }
                for candidate in resolved
            ],
        )
        for reason in discarded_by_validation:
            logger.info("Branded discard validation: %s", reason)
        for reason in discarded_by_ranking:
            logger.info("Branded discard ranking: %s", reason)
    if resolved:
        return resolved
    return _fallback_internal_candidates(profiles, original_input)


def _fallback_internal_candidates(
    profiles: list[ResolvedFoodProfile],
    original_input: str,
) -> list[FoodCandidate]:
    fallback_profiles = []
    for profile in profiles:
        alias_text = " ".join([profile.display_name, profile.canonical_name, *profile.uk_food_aliases])
        score = SequenceMatcher(None, normalise_text(original_input), normalise_text(alias_text)).ratio()
        if score >= 0.3:
            fallback_profiles.append((score, profile))
    fallback_profiles.sort(key=lambda item: item[0], reverse=True)
    return [
        FoodCandidate(
            candidate_id=str(uuid4()),
            profile_id=profile.profile_id,
            display_name=profile.display_name,
            matched_alias=profile.display_name,
            source_type=SourceType.INTERNAL_PROFILE,
            branded_vs_generic=BrandedVsGeneric.GENERIC,
            matched_brand_name=None,
            confidence=round(min(0.55, score), 3),
            requires_confirmation=True,
            portion_options=profile.default_uk_portions,
            match_reasons=["This was the closest internal UK profile we could find."],
        )
        for score, profile in fallback_profiles[:3]
    ]


def _should_try_branded_resolution(hint: GeminiFoodHint, original_input: str) -> bool:
    if hint.likely_branded or hint.brand_name:
        return True
    branded_cues = {
        "co op",
        "coop",
        "co-op",
        "tesco",
        "sainsburys",
        "sainsbury",
        "morrisons",
        "waitrose",
        "asda",
        "aldi",
        "lidl",
        "marks and spencer",
        "m&s",
        "sub",
        "sub roll",
        "crunch",
        "packet",
        "pack",
        "pot",
        "bar",
        "can",
        "bottle",
        "carton",
        "ready meal",
        "meal deal",
        "cola",
        "fizzy",
        "crisps",
        "biscuits",
        "cereal",
        "yoghurt",
        "juice",
    }
    normalized = normalise_text(" ".join([hint.label, *hint.aliases, original_input]))
    return any(cue in normalized for cue in branded_cues)


def _should_use_internal_profile(
    hint: GeminiFoodHint,
    profiles: list[ResolvedFoodProfile],
    original_input: str,
) -> bool:
    if hint.likely_branded or hint.brand_name:
        return False
    internal_candidates = _resolve_internal_candidates([hint], profiles, original_input)
    if not internal_candidates:
        return False
    strongest = internal_candidates[0]
    return strongest.confidence >= 0.72


def _candidate_sort_key(candidate: FoodCandidate) -> tuple[int, float]:
    return (_source_priority(candidate), candidate.confidence)


def _source_priority(candidate: FoodCandidate) -> int:
    if any("Previously confirmed by the user." in reason for reason in candidate.match_reasons):
        return 100
    if candidate.source_type == SourceType.OPENFOODFACTS and candidate.exactness == MatchExactness.EXACT:
        return 85
    if (
        candidate.source_type == SourceType.GEMINI_GROUNDED
        and candidate.branded_vs_generic == BrandedVsGeneric.BRANDED
        and candidate.exactness == MatchExactness.EXACT
        and candidate.source_detail_type is not None
    ):
        return 90
    if (
        candidate.source_type == SourceType.GEMINI_GROUNDED
        and candidate.branded_vs_generic == BrandedVsGeneric.BRANDED
        and candidate.exactness == MatchExactness.LIKELY_VARIANT
    ):
        return 80
    if (
        candidate.source_type == SourceType.GEMINI_GROUNDED
        and candidate.branded_vs_generic == BrandedVsGeneric.BRANDED
    ):
        return 75
    if candidate.source_type == SourceType.INTERNAL_PROFILE:
        return 40 if candidate.confidence < 0.6 else 55
    if candidate.source_type == SourceType.GEMINI_GROUNDED:
        return 60
    return 50
