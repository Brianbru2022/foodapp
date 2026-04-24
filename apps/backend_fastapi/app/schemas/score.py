from pydantic import Field

from app.schemas.analyze import ExtractedNutrition
from app.schemas.common import (
    BaseSchema,
    BrandedSourceType,
    DailyCategoryRating,
    BrandedVsGeneric,
    FoodContext,
    MatchExactness,
    MealType,
    NutritionSignals,
    ScoringFactorBreakdown,
    SourceType,
)


class ScoreFoodRequest(BaseSchema):
    analysis_id: str | None = None
    confirmed_profile_id: str
    confirmed_food_name: str
    portion_label: str
    portion_grams_estimate: float = Field(gt=0)
    meal_type: MealType | None = None
    original_input: str
    confidence: float = Field(ge=0, le=1)
    source_type: SourceType | None = None
    branded_vs_generic: BrandedVsGeneric | None = None
    matched_brand_name: str | None = None
    source_detail_type: BrandedSourceType | None = None
    source_url: str | None = None
    exactness: MatchExactness | None = None


class ScoredFoodResult(BaseSchema):
    confirmed_food_name: str
    profile_id: str
    portion_label: str
    portion_grams_estimate: float
    healthy_eating_score: int = Field(ge=0, le=100)
    diabetes_control_score: int = Field(ge=0, le=100)
    factor_breakdown: ScoringFactorBreakdown
    explanation: str
    healthy_eating_comment: str | None = None
    diabetes_control_comment: str | None = None
    alternative_suggestion: str | None = None
    nutrition_signals: NutritionSignals
    food_context: str | None = None
    nutrition_per_100g: ExtractedNutrition | None = None
    nutrition_per_serving: ExtractedNutrition | None = None
    nutrition_serving_label: str | None = None
    tags: list[str] = Field(default_factory=list)
    source_type: SourceType
    branded_vs_generic: BrandedVsGeneric
    matched_brand_name: str | None = None
    source_detail_type: BrandedSourceType | None = None
    source_url: str | None = None
    exactness: MatchExactness | None = None


class ScoreFoodResponse(BaseSchema):
    scored_food: ScoredFoodResult


class GeminiScoringAssessment(BaseSchema):
    food_context: FoodContext
    nutrition_signals: NutritionSignals
    confidence: float = Field(ge=0, le=1)
    assessment_notes: list[str] = Field(default_factory=list, max_length=6)


class HealthResponse(BaseSchema):
    status: str = "ok"
    gemini_configured: bool
    profiles_loaded: int


class DailySummaryRequest(BaseSchema):
    entries: list[ScoredFoodResult]


class DailySummaryResponse(BaseSchema):
    average_healthy_eating_score: int = Field(ge=0, le=100)
    average_diabetes_control_score: int = Field(ge=0, le=100)
    total_foods_logged: int = Field(ge=0)
    category_ratings: list[DailyCategoryRating]
