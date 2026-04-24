from pydantic import Field

from app.schemas.analyze import ExtractedNutrition
from app.schemas.common import (
    BaseSchema,
    BrandedSourceType,
    BrandedVsGeneric,
    FoodContext,
    MatchExactness,
    NutritionSignals,
    PortionOption,
    SourceType,
)


class ResolvedFoodProfile(BaseSchema):
    profile_id: str
    canonical_name: str
    display_name: str
    uk_food_aliases: list[str] = Field(default_factory=list)
    category: str
    source_type: SourceType = SourceType.INTERNAL_PROFILE
    branded_vs_generic: BrandedVsGeneric = BrandedVsGeneric.GENERIC
    matched_brand_name: str | None = None
    source_detail_type: BrandedSourceType | None = None
    source_url: str | None = None
    exactness: MatchExactness | None = None
    food_context: FoodContext | None = None
    nutrition_per_100g: ExtractedNutrition | None = None
    nutrition_per_serving: ExtractedNutrition | None = None
    nutrition_serving_label: str | None = None
    default_uk_portions: list[PortionOption]
    nutrition_signals: NutritionSignals
    swap_suggestions: list[str] = Field(default_factory=list)
    tags: list[str] = Field(default_factory=list)
