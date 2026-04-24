from fastapi import APIRouter

from app.core.errors import bad_request
from app.schemas.score import DailySummaryRequest, DailySummaryResponse, ScoreFoodRequest, ScoreFoodResponse, ScoredFoodResult
from app.schemas.analyze import FoodCandidate
from app.services.explanations.swap_suggester import choose_alternative
from app.services.explanations.template_explainer import build_axis_comments, build_explanation
from app.services.explanations.food_context import classify_food_context
from app.services.food_resolution.confirmed_cache import get_confirmed_profile, register_confirmed_resolution
from app.services.food_resolution.candidate_registry import get_registered_profile
from app.services.internal_profiles.loader import load_profiles_by_id
from app.services.openfoodfacts.client import OpenFoodFactsClient, openfoodfacts_product_to_profile
from app.services.gemini.client import GeminiClient
from app.services.scoring.assessment import apply_scoring_assessment
from app.services.scoring.daily_summary import build_daily_summary
from app.services.scoring.food_scoring import score_food

router = APIRouter(tags=["score"])


@router.post("/score/food", response_model=ScoreFoodResponse)
async def score_food_route(payload: ScoreFoodRequest) -> ScoreFoodResponse:
    profiles = load_profiles_by_id()
    profile = (
        profiles.get(payload.confirmed_profile_id)
        or get_confirmed_profile(payload.confirmed_profile_id)
        or get_registered_profile(payload.confirmed_profile_id)
    )
    if profile is None and payload.confirmed_profile_id.startswith("off:"):
        code = payload.confirmed_profile_id.split(":", maxsplit=1)[1]
        product = await OpenFoodFactsClient().fetch_product(code)
        if product is not None:
            profile = openfoodfacts_product_to_profile(product)
    if profile is None:
        raise bad_request("Unknown food profile.")

    assessment = await GeminiClient().assess_scoring(
        profile=profile,
        original_input=payload.original_input,
        meal_type=(payload.meal_type.value if payload.meal_type is not None else None),
    )
    profile = apply_scoring_assessment(profile, assessment)

    healthy_score, diabetes_score, factor_breakdown = score_food(profile)
    explanation = build_explanation(profile, factor_breakdown)
    healthy_comment, diabetes_comment = build_axis_comments(profile, factor_breakdown)
    scored_food = ScoredFoodResult(
        confirmed_food_name=payload.confirmed_food_name,
        profile_id=profile.profile_id,
        portion_label=payload.portion_label,
        portion_grams_estimate=payload.portion_grams_estimate,
        healthy_eating_score=healthy_score,
        diabetes_control_score=diabetes_score,
        factor_breakdown=factor_breakdown,
        explanation=explanation,
        healthy_eating_comment=healthy_comment,
        diabetes_control_comment=diabetes_comment,
        alternative_suggestion=choose_alternative(profile),
        nutrition_signals=profile.nutrition_signals,
        food_context=profile.food_context or classify_food_context(profile),
        nutrition_per_100g=profile.nutrition_per_100g,
        nutrition_per_serving=profile.nutrition_per_serving,
        nutrition_serving_label=profile.nutrition_serving_label,
        tags=profile.tags,
        source_type=profile.source_type,
        branded_vs_generic=profile.branded_vs_generic,
        matched_brand_name=profile.matched_brand_name,
        source_detail_type=profile.source_detail_type,
        source_url=profile.source_url,
        exactness=profile.exactness,
    )
    register_confirmed_resolution(
        original_input=payload.original_input,
        candidate=FoodCandidate(
            candidate_id=payload.confirmed_profile_id,
            profile_id=profile.profile_id,
            display_name=payload.confirmed_food_name,
            matched_alias=payload.confirmed_food_name,
            source_type=payload.source_type or profile.source_type,
            branded_vs_generic=payload.branded_vs_generic or profile.branded_vs_generic,
            matched_brand_name=payload.matched_brand_name or profile.matched_brand_name,
            confidence=payload.confidence,
            requires_confirmation=True,
            portion_options=profile.default_uk_portions,
            source_detail_type=payload.source_detail_type or profile.source_detail_type,
            source_url=payload.source_url or profile.source_url,
            exactness=payload.exactness or profile.exactness,
            match_reasons=["Previously confirmed by the user."],
        ),
        profile=profile,
    )
    return ScoreFoodResponse(scored_food=scored_food)


@router.post("/daily-summary", response_model=DailySummaryResponse)
async def daily_summary_route(payload: DailySummaryRequest) -> DailySummaryResponse:
    return build_daily_summary(payload.entries)
