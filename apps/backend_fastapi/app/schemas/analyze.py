from pydantic import Field

from app.schemas.common import (
    BaseSchema,
    BrandedSourceType,
    BrandedVsGeneric,
    LocaleCode,
    MatchExactness,
    MealType,
    PortionOption,
    SourceType,
)


class AnalyzeTextFoodRequest(BaseSchema):
    text: str = Field(min_length=1, max_length=250)
    meal_type: MealType | None = None
    locale: LocaleCode = "en-GB"


class GeminiFoodHint(BaseSchema):
    label: str = Field(min_length=1)
    aliases: list[str] = Field(default_factory=list, max_length=8)
    confidence: float = Field(ge=0, le=1)
    brand_name: str | None = None
    likely_branded: bool = False
    likely_portion_labels: list[str] = Field(default_factory=list, max_length=8)
    notes: list[str] = Field(default_factory=list, max_length=6)


class GeminiTextFoodInterpretation(BaseSchema):
    normalized_text: str = Field(min_length=1)
    likely_foods: list[GeminiFoodHint] = Field(min_length=1, max_length=5)
    uncertainty_notes: list[str] = Field(default_factory=list, max_length=6)
    clarifying_question: str | None = None


class ExtractedNutrition(BaseSchema):
    energy_kcal: float | None = Field(default=None, ge=0)
    fat_g: float | None = Field(default=None, ge=0)
    saturates_g: float | None = Field(default=None, ge=0)
    carbohydrates_g: float | None = Field(default=None, ge=0)
    sugars_g: float | None = Field(default=None, ge=0)
    fibre_g: float | None = Field(default=None, ge=0)
    protein_g: float | None = Field(default=None, ge=0)
    salt_g: float | None = Field(default=None, ge=0)


class GeminiBrandedProductLookup(BaseSchema):
    product_name: str = Field(min_length=1)
    brand_name: str | None = None
    pack_size: str | None = None
    serving_size: str | None = None
    nutrition_per_100g: ExtractedNutrition | None = None
    nutrition_per_pack_or_serving: ExtractedNutrition | None = None
    source_url: str | None = None
    source_type: BrandedSourceType
    exactness: MatchExactness
    confidence: float = Field(ge=0, le=1)
    requires_confirmation: bool = True
    notes: list[str] = Field(default_factory=list, max_length=6)


class FoodCandidate(BaseSchema):
    candidate_id: str
    profile_id: str
    display_name: str
    matched_alias: str
    source_type: SourceType
    branded_vs_generic: BrandedVsGeneric
    matched_brand_name: str | None = None
    confidence: float = Field(ge=0, le=1)
    requires_confirmation: bool = True
    portion_options: list[PortionOption]
    source_detail_type: BrandedSourceType | None = None
    source_url: str | None = None
    exactness: MatchExactness | None = None
    nutrition_hints: list[str] = Field(default_factory=list, max_length=6)
    match_reasons: list[str] = Field(default_factory=list)


class AnalyzeTextFoodResponse(BaseSchema):
    analysis_id: str
    original_input: str
    needs_user_confirmation: bool = True
    clarifying_question: str | None = None
    candidates: list[FoodCandidate]
    uncertainty_notes: list[str] = Field(default_factory=list)
