from app.schemas.analyze import ExtractedNutrition
from app.schemas.common import FoodContext, NutritionSignals
from app.schemas.food_profiles import ResolvedFoodProfile
from app.schemas.score import GeminiScoringAssessment


def apply_scoring_assessment(
    profile: ResolvedFoodProfile,
    assessment: GeminiScoringAssessment | None,
) -> ResolvedFoodProfile:
    if assessment is None or assessment.confidence < 0.65:
        return _apply_guardrails(profile)

    adjusted = profile.model_copy(
        update={
            "food_context": assessment.food_context,
            "nutrition_signals": _merge_with_guardrails(
                base=profile.nutrition_signals,
                assessed=assessment.nutrition_signals,
                food_context=assessment.food_context,
                nutrition_per_100g=profile.nutrition_per_100g,
                nutrition_per_serving=profile.nutrition_per_serving,
                display_name=profile.display_name,
                tags=profile.tags,
            ),
        }
    )
    return _apply_guardrails(adjusted)


def _apply_guardrails(profile: ResolvedFoodProfile) -> ResolvedFoodProfile:
    context = profile.food_context
    signals = profile.nutrition_signals
    lowered_name = profile.display_name.lower()
    nutrition = profile.nutrition_per_100g or profile.nutrition_per_serving
    sugars = nutrition.sugars_g if nutrition is not None else None
    carbs = nutrition.carbohydrates_g if nutrition is not None else None

    if context == "diet soft drink" or any(word in lowered_name for word in ["zero", "sugar free", "sugar-free", "diet"]):
        updated = signals.model_copy(
            update={
                "added_sugar_level": 0 if sugars is None or sugars <= 0.5 else min(signals.added_sugar_level, 1),
                "liquid_sugar": False,
                "glycaemic_impact": min(signals.glycaemic_impact, 1),
                "carb_quality": max(signals.carb_quality, 1),
                "protein_level": 0,
                "fibre_level": 0,
                "meal_balance_support": min(signals.meal_balance_support, 1),
                "portion_energy_density": min(signals.portion_energy_density, 1),
            }
        )
        return profile.model_copy(update={"food_context": "diet soft drink", "nutrition_signals": updated})

    if context == "water" or lowered_name.strip() == "water":
        updated = signals.model_copy(
            update={
                "added_sugar_level": 0,
                "liquid_sugar": False,
                "glycaemic_impact": 0,
                "protein_level": 0,
                "fibre_level": 0,
                "portion_energy_density": 0,
                "meal_balance_support": 0,
            }
        )
        return profile.model_copy(update={"food_context": "water", "nutrition_signals": updated})

    if context in {"tea/coffee", "milk-based drink"}:
        updated = signals.model_copy(
            update={
                "fibre_level": 0,
                "wholegrain_presence": 0,
                "fruit_presence": 0 if context == "tea/coffee" else signals.fruit_presence,
            }
        )
        return profile.model_copy(update={"nutrition_signals": updated})

    if context == "sugary soft drink":
        updated = signals.model_copy(
            update={
                "liquid_sugar": True,
                "added_sugar_level": max(signals.added_sugar_level, 2 if sugars is None or sugars < 5 else 3),
                "glycaemic_impact": max(signals.glycaemic_impact, 3 if carbs is None or carbs >= 5 else 2),
                "protein_level": 0,
                "fibre_level": 0,
            }
        )
        return profile.model_copy(update={"food_context": "sugary soft drink", "nutrition_signals": updated})

    return profile


def _merge_with_guardrails(
    *,
    base: NutritionSignals,
    assessed: NutritionSignals,
    food_context: FoodContext,
    nutrition_per_100g: ExtractedNutrition | None,
    nutrition_per_serving: ExtractedNutrition | None,
    display_name: str,
    tags: list[str],
) -> NutritionSignals:
    merged = assessed.model_copy()
    name = display_name.lower()
    nutrition = nutrition_per_100g or nutrition_per_serving
    sugars = nutrition.sugars_g if nutrition is not None and nutrition.sugars_g is not None else None
    carbs = nutrition.carbohydrates_g if nutrition is not None and nutrition.carbohydrates_g is not None else None

    if food_context in {"water", "diet soft drink", "sugary soft drink", "tea/coffee", "milk-based drink", "fruit juice"}:
        merged = merged.model_copy(
            update={
                "fibre_level": 0 if food_context in {"water", "diet soft drink", "tea/coffee"} else merged.fibre_level,
                "wholegrain_presence": 0,
                "fruit_presence": 0 if food_context not in {"fruit juice"} else max(merged.fruit_presence, 1),
                "vegetable_presence": 0,
                "legume_presence": 0,
            }
        )

    if food_context == "diet soft drink" or any(word in name for word in ["diet", "zero", "sugar-free", "sugar free"]):
        merged = merged.model_copy(
            update={
                "added_sugar_level": 0 if sugars is None or sugars <= 0.5 else min(merged.added_sugar_level, 1),
                "liquid_sugar": False,
                "glycaemic_impact": min(merged.glycaemic_impact, 1),
                "protein_level": 0,
                "meal_balance_support": min(merged.meal_balance_support, 1),
                "portion_energy_density": min(merged.portion_energy_density, 1),
                "processing_level": max(base.processing_level, merged.processing_level),
            }
        )

    if food_context == "water":
        merged = merged.model_copy(
            update={
                "added_sugar_level": 0,
                "liquid_sugar": False,
                "glycaemic_impact": 0,
                "processing_level": min(merged.processing_level, 1),
                "protein_level": 0,
                "fibre_level": 0,
                "portion_energy_density": 0,
                "meal_balance_support": 0,
            }
        )

    if food_context == "sugary soft drink":
        merged = merged.model_copy(
            update={
                "liquid_sugar": True,
                "added_sugar_level": max(merged.added_sugar_level, 2 if sugars is None or sugars < 5 else 3),
                "glycaemic_impact": max(merged.glycaemic_impact, 3 if carbs is None or carbs >= 5 else 2),
                "protein_level": 0,
                "portion_energy_density": max(merged.portion_energy_density, 1),
            }
        )

    if "drink" in tags or food_context in {"water", "diet soft drink", "sugary soft drink", "tea/coffee", "milk-based drink", "fruit juice"}:
        merged = merged.model_copy(
            update={
                "meal_balance_support": min(merged.meal_balance_support, 1),
            }
        )

    return merged
