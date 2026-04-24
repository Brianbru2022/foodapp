from app.schemas.score import ScoredFoodResult
from app.services.internal_profiles.loader import load_profiles_by_id
from app.services.scoring.daily_summary import build_daily_summary
from app.services.scoring.food_scoring import score_food


def _entry(profile_id: str) -> ScoredFoodResult:
    profile = load_profiles_by_id()[profile_id]
    healthy, diabetes, factor_breakdown = score_food(profile)
    return ScoredFoodResult(
        confirmed_food_name=profile.display_name,
        profile_id=profile.profile_id,
        portion_label=profile.default_uk_portions[0].label,
        portion_grams_estimate=profile.default_uk_portions[0].grams_estimate,
        healthy_eating_score=healthy,
        diabetes_control_score=diabetes,
        factor_breakdown=factor_breakdown,
        explanation="test",
        alternative_suggestion=None,
        nutrition_signals=profile.nutrition_signals,
        tags=profile.tags,
        source_type=profile.source_type,
        branded_vs_generic=profile.branded_vs_generic,
        matched_brand_name=profile.matched_brand_name,
        source_detail_type=profile.source_detail_type,
        source_url=profile.source_url,
        exactness=profile.exactness,
    )


def test_daily_summary_contains_all_categories() -> None:
    summary = build_daily_summary([_entry("porridge"), _entry("banana"), _entry("white_toast")])
    assert summary.total_foods_logged == 3
    assert len(summary.category_ratings) == 7


def test_daily_summary_is_deterministic() -> None:
    entries = [_entry("beans_on_toast"), _entry("latte"), _entry("crisps")]
    summary_one = build_daily_summary(entries)
    summary_two = build_daily_summary(entries)
    assert summary_one.model_dump() == summary_two.model_dump()
