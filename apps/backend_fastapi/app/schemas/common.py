from enum import StrEnum
from typing import Literal

from pydantic import BaseModel, ConfigDict, Field


class BaseSchema(BaseModel):
    model_config = ConfigDict(extra="forbid", populate_by_name=True)


class MealType(StrEnum):
    BREAKFAST = "breakfast"
    LUNCH = "lunch"
    DINNER = "dinner"
    SNACK = "snack"
    DRINK = "drink"
    UNKNOWN = "unknown"


class SourceType(StrEnum):
    INTERNAL_PROFILE = "internal_profile"
    OPENFOODFACTS = "openfoodfacts"
    GEMINI_GROUNDED = "gemini_grounded"


class BrandedSourceType(StrEnum):
    SUPPLIER = "supplier"
    MANUFACTURER = "manufacturer"
    RETAILER = "retailer"
    OTHER = "other"


class MatchExactness(StrEnum):
    EXACT = "exact"
    LIKELY_VARIANT = "likely_variant"
    GENERIC_FALLBACK = "generic_fallback"


class BrandedVsGeneric(StrEnum):
    BRANDED = "branded"
    GENERIC = "generic"


class Impact(StrEnum):
    POSITIVE = "positive"
    NEUTRAL = "neutral"
    NEGATIVE = "negative"


class RatingLabel(StrEnum):
    EXCELLENT = "Excellent"
    GOOD = "Good"
    FAIR = "Fair"
    NEEDS_WORK = "Needs Work"
    POOR = "Poor"


class PortionOption(BaseSchema):
    label: str = Field(min_length=1)
    grams_estimate: float = Field(gt=0)
    is_default: bool = False


class NutritionSignals(BaseSchema):
    fibre_level: int = Field(ge=0, le=3)
    protein_level: int = Field(ge=0, le=3)
    carb_quality: int = Field(ge=0, le=3)
    glycaemic_impact: int = Field(ge=0, le=3)
    added_sugar_level: int = Field(ge=0, le=3)
    liquid_sugar: bool = False
    processing_level: int = Field(ge=0, le=3)
    saturated_fat_level: int = Field(ge=0, le=3)
    vegetable_presence: int = Field(ge=0, le=3)
    wholegrain_presence: int = Field(ge=0, le=3)
    legume_presence: int = Field(ge=0, le=3)
    fruit_presence: int = Field(ge=0, le=3)
    portion_energy_density: int = Field(ge=0, le=3)
    meal_balance_support: int = Field(ge=0, le=3)


class ScoreFactor(BaseSchema):
    key: str
    label: str
    impact: Impact
    points: int
    reason: str


class ScoringFactorBreakdown(BaseSchema):
    healthy_eating_factors: list[ScoreFactor]
    diabetes_control_factors: list[ScoreFactor]


class DailyCategoryRating(BaseSchema):
    category: str
    rating_label: RatingLabel
    explanation: str


LocaleCode = Literal["en-GB"]
FoodContext = Literal[
    "water",
    "diet soft drink",
    "sugary soft drink",
    "tea/coffee",
    "milk-based drink",
    "fruit juice",
    "whole fruit",
    "yoghurt",
    "crisps/snack food",
    "sandwich",
    "mixed meal",
    "dessert/sweet treat",
    "condiment",
]
