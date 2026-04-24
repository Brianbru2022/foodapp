from uuid import uuid4

from app.schemas.analyze import (
    ExtractedNutrition,
    FoodCandidate,
    GeminiBrandedProductLookup,
    GeminiFoodHint,
)
from app.schemas.common import (
    BrandedSourceType,
    BrandedVsGeneric,
    MatchExactness,
    NutritionSignals,
    PortionOption,
    SourceType,
)
from app.schemas.food_profiles import ResolvedFoodProfile
from app.services.food_resolution.alias_normalizer import normalise_text
from app.services.explanations.food_context import classify_food_context


def build_gemini_grounded_candidate(
    *,
    hint: GeminiFoodHint,
    original_input: str,
    lookup: GeminiBrandedProductLookup | None = None,
) -> tuple[FoodCandidate, ResolvedFoodProfile]:
    profile_id = f"gem:{uuid4()}"
    label = _display_name(hint, lookup)
    signals = infer_nutrition_signals(
        label=lookup.product_name if lookup is not None else hint.label,
        aliases=hint.aliases,
        brand_name=lookup.brand_name if lookup is not None else hint.brand_name,
        original_input=original_input,
        nutrition_per_100g=lookup.nutrition_per_100g if lookup is not None else None,
        nutrition_per_pack_or_serving=(
            lookup.nutrition_per_pack_or_serving if lookup is not None else None
        ),
        serving_size=lookup.serving_size if lookup is not None else None,
        pack_size=lookup.pack_size if lookup is not None else None,
    )

    source_detail_type = lookup.source_type if lookup is not None else None
    source_url = lookup.source_url if lookup is not None else None
    exactness = lookup.exactness if lookup is not None else MatchExactness.GENERIC_FALLBACK
    branded_vs_generic = (
        BrandedVsGeneric.BRANDED
        if _is_branded_hint(hint) or lookup is not None
        else BrandedVsGeneric.GENERIC
    )
    default_portions = _portion_options(
        hint,
        pack_size=lookup.pack_size if lookup is not None else None,
        serving_size=lookup.serving_size if lookup is not None else None,
    )

    profile = ResolvedFoodProfile(
        profile_id=profile_id,
        canonical_name=normalise_text(label),
        display_name=label,
        uk_food_aliases=_aliases_for_profile(hint, original_input),
        category=_category_from_text(label, hint.aliases, original_input),
        source_type=SourceType.GEMINI_GROUNDED,
        branded_vs_generic=branded_vs_generic,
        matched_brand_name=lookup.brand_name if lookup is not None else hint.brand_name,
        source_detail_type=source_detail_type,
        source_url=source_url,
        exactness=exactness,
        food_context=None,
        nutrition_per_100g=lookup.nutrition_per_100g if lookup is not None else None,
        nutrition_per_serving=lookup.nutrition_per_pack_or_serving if lookup is not None else None,
        nutrition_serving_label=(
            (lookup.serving_size or lookup.pack_size)
            if lookup is not None
            else None
        ),
        default_uk_portions=default_portions,
        nutrition_signals=signals,
        swap_suggestions=_swap_suggestions(label, signals),
        tags=_tags_from_text(label, hint.aliases, original_input),
    )
    profile = profile.model_copy(update={"food_context": classify_food_context(profile)})
    candidate = FoodCandidate(
        candidate_id=str(uuid4()),
        profile_id=profile_id,
        display_name=label,
        matched_alias=hint.aliases[0] if hint.aliases else hint.label,
        source_type=SourceType.GEMINI_GROUNDED,
        branded_vs_generic=profile.branded_vs_generic,
        matched_brand_name=profile.matched_brand_name,
        confidence=min(
            0.99,
            round(
                ((lookup.confidence if lookup is not None else hint.confidence) * 0.7)
                + (hint.confidence * 0.3),
                3,
            ),
        ),
        requires_confirmation=True,
        portion_options=default_portions,
        source_detail_type=source_detail_type,
        source_url=source_url,
        exactness=exactness,
        nutrition_hints=_nutrition_hints(
            signals,
            profile.branded_vs_generic,
            lookup=lookup,
        ),
        match_reasons=_match_reasons(hint, lookup),
    )
    return candidate, profile


def infer_nutrition_signals(
    *,
    label: str,
    aliases: list[str],
    brand_name: str | None,
    original_input: str,
    nutrition_per_100g: ExtractedNutrition | None = None,
    nutrition_per_pack_or_serving: ExtractedNutrition | None = None,
    serving_size: str | None = None,
    pack_size: str | None = None,
) -> NutritionSignals:
    text = normalise_text(" ".join([label, *aliases, brand_name or "", original_input]))

    has_tuna = "tuna" in text
    has_chicken = "chicken" in text
    has_cheese = "cheese" in text
    has_salad = any(word in text for word in ["salad", "lettuce", "tomato", "cucumber"])
    has_fish = "fish" in text
    has_beans = "bean" in text
    has_fruit = any(word in text for word in ["fruit", "apple", "banana", "berry", "orange"])
    has_wholegrain = any(word in text for word in ["wholegrain", "wholemeal", "seeded", "brown", "oat"])
    is_sub_or_roll = any(word in text for word in ["sub", "roll", "baguette", "sandwich"])
    is_drink = any(word in text for word in ["drink", "cola", "juice", "soda", "latte", "tea", "coffee"])
    is_fizzy = any(word in text for word in ["cola", "fizzy", "soda"])
    is_diet = any(word in text for word in ["diet", "zero", "no-added-sugar"])
    is_biscuit = any(word in text for word in ["biscuit", "cookie"])
    is_crisps = any(word in text for word in ["crisps", "chips"])

    if nutrition_per_100g is not None or nutrition_per_pack_or_serving is not None:
        return _signals_from_extracted_nutrition(
            text=text,
            nutrition_per_100g=nutrition_per_100g,
            nutrition_per_pack_or_serving=nutrition_per_pack_or_serving,
            serving_size=serving_size,
            pack_size=pack_size,
        )

    protein_level = (
        3
        if has_tuna or has_chicken or has_fish
        else 2
        if has_cheese or has_beans
        else 0
        if is_fizzy
        else 1
    )
    fibre_level = (
        3
        if has_beans
        else 2
        if has_salad or has_wholegrain or has_fruit
        else 0
        if is_fizzy
        else 1
    )
    carb_quality = (
        3
        if has_wholegrain or has_beans
        else 2
        if has_salad or has_fruit
        else 0
        if is_sub_or_roll or is_biscuit or is_crisps
        else 1
    )
    added_sugar_level = (
        3
        if is_fizzy and not is_diet
        else 2
        if is_biscuit or "sweet" in text
        else 0
        if is_diet
        else 1
    )
    liquid_sugar = is_fizzy and not is_diet
    glycaemic_impact = (
        3
        if liquid_sugar or (is_sub_or_roll and fibre_level <= 1 and protein_level <= 1)
        else 1
        if has_beans or has_wholegrain or protein_level >= 2
        else 2
    )
    processing_level = (
        3
        if is_fizzy or is_biscuit or is_crisps
        else 2
        if _is_branded_hint_like(text) or is_sub_or_roll
        else 1
    )
    saturated_fat_level = 2 if has_cheese else 1 if is_sub_or_roll else 0
    vegetable_presence = 2 if has_salad else 0
    wholegrain_presence = 2 if has_wholegrain else 0
    legume_presence = 3 if has_beans else 0
    fruit_presence = 3 if has_fruit else 0
    portion_energy_density = 2 if is_sub_or_roll or is_crisps else 3 if is_fizzy else 1
    meal_balance_support = (
        3
        if protein_level >= 2 and (vegetable_presence >= 1 or legume_presence >= 2)
        else 2
        if protein_level >= 2
        else 0
        if liquid_sugar
        else 1
    )

    return NutritionSignals(
        fibre_level=fibre_level,
        protein_level=protein_level,
        carb_quality=carb_quality,
        glycaemic_impact=glycaemic_impact,
        added_sugar_level=added_sugar_level,
        liquid_sugar=liquid_sugar,
        processing_level=processing_level,
        saturated_fat_level=saturated_fat_level,
        vegetable_presence=vegetable_presence,
        wholegrain_presence=wholegrain_presence,
        legume_presence=legume_presence,
        fruit_presence=fruit_presence,
        portion_energy_density=portion_energy_density,
        meal_balance_support=meal_balance_support,
    )


def _signals_from_extracted_nutrition(
    *,
    text: str,
    nutrition_per_100g: ExtractedNutrition | None,
    nutrition_per_pack_or_serving: ExtractedNutrition | None,
    serving_size: str | None,
    pack_size: str | None,
) -> NutritionSignals:
    per_100g = nutrition_per_100g or ExtractedNutrition()
    per_serving = nutrition_per_pack_or_serving or ExtractedNutrition()
    fibre = per_100g.fibre_g or 0.0
    protein = per_100g.protein_g or 0.0
    sugars = per_100g.sugars_g or 0.0
    carbs = per_100g.carbohydrates_g or 0.0
    saturates = per_100g.saturates_g or 0.0
    kcal = per_100g.energy_kcal or 0.0

    is_drink = any(word in text for word in ["drink", "cola", "juice", "soda", "latte", "tea", "coffee"]) or "ml" in text
    has_wholegrain = any(word in text for word in ["wholegrain", "wholemeal", "seeded", "oat", "oats"])
    has_legumes = any(word in text for word in ["bean", "beans", "lentil", "chickpea", "pulse"])
    has_vegetables = any(word in text for word in ["vegetable", "salad", "pea", "tomato", "spinach", "broccoli"])
    has_fruit = any(word in text for word in ["fruit", "apple", "banana", "berry", "orange"])

    serving_kcal = per_serving.energy_kcal or (
        ((kcal * (_extract_quantity(serving_size or "") or _extract_quantity(pack_size or "") or 100.0)) / 100)
        if kcal
        else 0.0
    )

    fibre_level = 3 if fibre >= 6 else 2 if fibre >= 3 else 1 if fibre >= 1.5 else 0
    protein_level = 3 if protein >= 15 else 2 if protein >= 8 else 1 if protein >= 3 else 0
    added_sugar_level = (
        3
        if (is_drink and sugars >= 5) or sugars >= 22.5
        else 2
        if sugars >= 10
        else 1
        if sugars >= 5
        else 0
    )
    liquid_sugar = is_drink and sugars >= 5 and "diet" not in text and "zero" not in text and "no-added-sugar" not in text
    carb_quality = (
        3
        if has_wholegrain or fibre >= 6 or has_legumes
        else 2
        if fibre >= 3 or has_fruit or has_vegetables
        else 0
        if carbs >= 15 and sugars >= 10 and fibre < 2
        else 1
    )
    glycaemic_impact = (
        0
        if has_legumes or (fibre >= 6 and sugars < 5)
        else 1
        if has_wholegrain or fibre >= 3 or protein >= 8
        else 3
        if liquid_sugar or (carbs >= 20 and fibre < 2 and sugars >= 10)
        else 2
    )
    processing_level = (
        3
        if any(word in text for word in ["cola", "fizzy", "crisps", "biscuit", "ready meal", "bar"])
        else 2
        if any(word in text for word in ["pack", "packet", "pot", "bottle", "carton", "sub", "roll"])
        else 1
    )
    saturated_fat_level = 3 if saturates >= 5 else 2 if saturates >= 2 else 1 if saturates >= 1 else 0
    vegetable_presence = 3 if has_vegetables and fibre >= 4 else 2 if has_vegetables else 0
    wholegrain_presence = 3 if has_wholegrain and fibre >= 6 else 2 if has_wholegrain else 0
    legume_presence = 3 if has_legumes else 0
    fruit_presence = 3 if has_fruit else 0
    portion_energy_density = 3 if serving_kcal >= 300 or kcal >= 300 else 2 if serving_kcal >= 180 or kcal >= 180 else 1 if serving_kcal >= 90 or kcal >= 90 else 0
    meal_balance_support = (
        3
        if protein_level >= 2 and (vegetable_presence >= 2 or legume_presence >= 2 or fibre_level >= 2)
        else 2
        if protein_level >= 2 or fibre_level >= 2
        else 0
        if liquid_sugar
        else 1
    )

    return NutritionSignals(
        fibre_level=fibre_level,
        protein_level=protein_level,
        carb_quality=carb_quality,
        glycaemic_impact=glycaemic_impact,
        added_sugar_level=added_sugar_level,
        liquid_sugar=liquid_sugar,
        processing_level=processing_level,
        saturated_fat_level=saturated_fat_level,
        vegetable_presence=vegetable_presence,
        wholegrain_presence=wholegrain_presence,
        legume_presence=legume_presence,
        fruit_presence=fruit_presence,
        portion_energy_density=portion_energy_density,
        meal_balance_support=meal_balance_support,
    )


def _portion_options(
    hint: GeminiFoodHint,
    *,
    pack_size: str | None,
    serving_size: str | None,
) -> list[PortionOption]:
    options: list[PortionOption] = []
    if serving_size:
        options.append(
            PortionOption(
                label="1 serving",
                grams_estimate=_extract_quantity(serving_size) or _portion_grams(serving_size),
                is_default=True,
            )
        )
    if pack_size:
        options.append(
            PortionOption(
                label=_container_label(pack_size),
                grams_estimate=_extract_quantity(pack_size) or _portion_grams(pack_size),
                is_default=not options,
            )
        )

    labels = hint.likely_portion_labels[:3] or ["1 serving"]
    seen = {(option.label, int(round(option.grams_estimate))) for option in options}
    for index, label in enumerate(labels):
        grams_estimate = _portion_grams(label)
        key = (label, int(round(grams_estimate)))
        if key in seen:
            continue
        seen.add(key)
        options.append(
            PortionOption(
                label=label,
                grams_estimate=grams_estimate,
                is_default=(index == 0 and not any(item.is_default for item in options)),
            )
        )
    if not options:
        options.append(PortionOption(label="1 serving", grams_estimate=150, is_default=True))
    return options[:4]


def _portion_grams(label: str) -> float:
    text = normalise_text(label)
    if "can" in text:
        return 330
    if "bottle" in text:
        return 500
    if "carton" in text:
        return 250
    if "pot" in text:
        return 150
    if "packet" in text or "pack" in text:
        return 45
    if "bar" in text:
        return 50
    if "mug" in text:
        return 280
    if "glass" in text:
        return 250
    if "bowl" in text:
        return 250
    if "slice" in text:
        return 36 if "2" not in text else 72
    if "roll" in text or "sub" in text or "sandwich" in text:
        return 180
    if "small" in text:
        return 180
    if "large" in text:
        return 360
    return 150


def _display_name(hint: GeminiFoodHint, lookup: GeminiBrandedProductLookup | None) -> str:
    if lookup is not None:
        if lookup.brand_name and lookup.brand_name.lower() not in lookup.product_name.lower():
            return f"{lookup.brand_name} {lookup.product_name}".strip()
        return lookup.product_name
    if hint.brand_name and hint.brand_name.lower() not in hint.label.lower():
        return f"{hint.brand_name} {hint.label.title()}"
    return hint.label.title()


def _aliases_for_profile(hint: GeminiFoodHint, original_input: str) -> list[str]:
    aliases = [*hint.aliases, hint.label, original_input]
    deduped: list[str] = []
    seen: set[str] = set()
    for alias in aliases:
        normalized = normalise_text(alias)
        if normalized and normalized not in seen:
            seen.add(normalized)
            deduped.append(alias)
    return deduped[:6]


def _is_branded_hint(hint: GeminiFoodHint) -> bool:
    return hint.likely_branded or hint.brand_name is not None


def _is_branded_hint_like(text: str) -> bool:
    return any(word in text for word in ["packet", "pack", "pot", "bar", "can", "bottle", "carton", "meal deal", "ready meal"])


def _nutrition_hints(
    signals: NutritionSignals,
    branded_vs_generic: BrandedVsGeneric,
    *,
    lookup: GeminiBrandedProductLookup | None,
) -> list[str]:
    hints: list[str] = []
    if branded_vs_generic == BrandedVsGeneric.BRANDED:
        if lookup is not None and lookup.source_url:
            hints.append("Nutrition was inferred from a matched product page.")
        else:
            hints.append("Branded product was not fully verified on a product page.")
    if lookup is not None and lookup.exactness == MatchExactness.LIKELY_VARIANT:
        hints.append("This looks like a close product variant rather than an exact pack.")
    if signals.protein_level >= 2:
        hints.append("Likely a useful protein source.")
    if signals.fibre_level >= 2:
        hints.append("May offer some fibre support.")
    if signals.liquid_sugar:
        hints.append("Likely a sugary drink.")
    elif signals.added_sugar_level >= 2:
        hints.append("Likely higher in added sugar.")
    if signals.carb_quality <= 1:
        hints.append("Carbohydrate quality may be on the refined side.")
    return hints[:4]


def _match_reasons(
    hint: GeminiFoodHint,
    lookup: GeminiBrandedProductLookup | None,
) -> list[str]:
    if lookup is None:
        return [
            "We could not verify a product listing, so this is based on the food description itself.",
            *hint.notes[:1],
        ]

    source_reason = {
        BrandedSourceType.SUPPLIER: "Matched from an official supplier page.",
        BrandedSourceType.MANUFACTURER: "Matched from an official manufacturer page.",
        BrandedSourceType.RETAILER: "Matched from a retailer product page.",
        BrandedSourceType.OTHER: "Matched from a product page with visible nutrition details.",
    }[lookup.source_type]
    exactness_reason = {
        MatchExactness.EXACT: "This appears to be an exact product match.",
        MatchExactness.LIKELY_VARIANT: "This appears to be a likely product variant.",
        MatchExactness.GENERIC_FALLBACK: "This is still based on the product description rather than a verified listing.",
    }[lookup.exactness]
    return [source_reason, exactness_reason, *lookup.notes[:1], *hint.notes[:1]]


def _swap_suggestions(label: str, signals: NutritionSignals) -> list[str]:
    text = normalise_text(label)
    if signals.liquid_sugar:
        return ["Try water, a diet fizzy drink, or no-added-sugar squash next time."]
    if "sub" in text or "roll" in text:
        return ["Try a smaller roll or add a salad-rich filling next time."]
    if "sandwich" in text and signals.vegetable_presence == 0:
        return ["Try adding some salad or choosing a wholegrain option next time."]
    if signals.carb_quality <= 1:
        return ["A higher-fibre or more balanced option may feel steadier next time."]
    return []


def _tags_from_text(label: str, aliases: list[str], original_input: str) -> list[str]:
    text = normalise_text(" ".join([label, *aliases, original_input]))
    tags: list[str] = ["unresolved_food"]
    if any(word in text for word in ["drink", "cola", "juice", "tea", "coffee", "latte"]):
        tags.append("drink")
    if any(word in text for word in ["sandwich", "roll", "sub", "baguette"]):
        tags.append("sandwich")
    if "tuna" in text:
        tags.append("fish")
    if "salad" in text:
        tags.append("salad")
    if any(word in text for word in ["crisps", "biscuit", "bar", "snack"]):
        tags.append("snack")
    return list(dict.fromkeys(tags))


def _category_from_text(label: str, aliases: list[str], original_input: str) -> str:
    text = normalise_text(" ".join([label, *aliases, original_input]))
    if any(word in text for word in ["sandwich", "roll", "sub", "baguette"]):
        return "sandwich"
    if any(word in text for word in ["drink", "cola", "juice", "tea", "coffee", "latte"]):
        return "drink"
    if any(word in text for word in ["crisps", "biscuit", "bar", "snack"]):
        return "snack"
    return "food"


def _extract_quantity(text: str) -> float | None:
    import re

    match = re.search(r"(\d+(?:[.,]\d+)?)\s*(g|ml)", text.lower())
    if not match:
        return None
    return float(match.group(1).replace(",", "."))


def _container_label(text: str) -> str:
    normalized = normalise_text(text)
    if "can" in normalized:
        return "1 can"
    if "bottle" in normalized:
        return "1 bottle"
    if "carton" in normalized:
        return "1 carton"
    if "pot" in normalized:
        return "1 pot"
    if "packet" in normalized or "pack" in normalized or "bag" in normalized:
        return "1 packet"
    if "bar" in normalized:
        return "1 bar"
    return "1 pack"
