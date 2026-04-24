from app.schemas.common import NutritionSignals
from app.schemas.food_profiles import ResolvedFoodProfile
from app.services.explanations.food_context import classify_food_context
from app.services.scoring.models import breakdown, factor


def score_food(profile: ResolvedFoodProfile) -> tuple[int, int, object]:
    signals = profile.nutrition_signals
    context = classify_food_context(profile)
    healthy_factors = _healthy_eating_factors(signals, context)
    diabetes_factors = _diabetes_control_factors(signals, context)
    healthy_score = _clamp(50 + sum(item.points for item in healthy_factors))
    diabetes_score = _clamp(50 + sum(item.points for item in diabetes_factors))
    return healthy_score, diabetes_score, breakdown(healthy_factors, diabetes_factors)


def _healthy_eating_factors(signals: NutritionSignals, context: str):
    factors = []
    drink_contexts = {
        "water",
        "diet soft drink",
        "sugary soft drink",
        "tea/coffee",
        "milk-based drink",
        "fruit juice",
    }
    drink_like = context in drink_contexts

    if signals.fibre_level >= 3:
        factors.append(factor("fibre_high", "High fibre", 12, "it adds a strong source of fibre"))
    elif signals.fibre_level == 2:
        factors.append(factor("fibre_medium", "Useful fibre", 8, "it offers a helpful amount of fibre"))
    elif signals.fibre_level == 0 and not drink_like:
        factors.append(factor("fibre_low", "Low fibre", -8, "it is quite low in fibre"))

    if signals.wholegrain_presence >= 2:
        points = 10 if signals.wholegrain_presence == 3 else 6
        factors.append(factor("wholegrain", "Wholegrain support", points, "wholegrain ingredients support steadier eating patterns"))
    if signals.vegetable_presence >= 2:
        points = 10 if signals.vegetable_presence == 3 else 6
        factors.append(factor("vegetables", "Vegetable content", points, "vegetables make this feel more balanced"))
    if signals.legume_presence >= 2:
        points = 8 if signals.legume_presence == 3 else 5
        factors.append(factor("legumes", "Legume support", points, "beans or pulses add fibre and structure"))
    if signals.fruit_presence == 3:
        factors.append(factor("fruit", "Fruit content", 6, "fruit adds some natural fibre and micronutrients"))
    if signals.protein_level >= 2:
        points = 8 if signals.protein_level == 3 else 4
        factors.append(factor("protein", "Protein support", points, "it offers useful protein support"))
    if signals.processing_level >= 2:
        points = -10 if signals.processing_level == 3 else -6
        factors.append(factor("processing", "Processing level", points, "it is more processed than a simple whole-food option"))
    if signals.added_sugar_level >= 2:
        points = -10 if signals.added_sugar_level == 3 else -6
        factors.append(factor("added_sugar", "Added sugar", points, "it likely contains a fair amount of added sugar"))
    if signals.saturated_fat_level >= 2:
        points = -8 if signals.saturated_fat_level == 3 else -4
        factors.append(factor("saturated_fat", "Saturated fat", points, "it is on the heavier side for saturated fat"))
    if signals.portion_energy_density >= 2:
        points = -8 if signals.portion_energy_density == 3 else -4
        factors.append(factor("energy_density", "Energy density", points, "the typical portion is fairly energy dense"))
    if context == "water":
        factors.append(factor("hydration", "Hydration support", 10, "it helps with hydration without adding sugar"))
    elif context == "diet soft drink":
        factors.append(factor("sugar_free", "Sugar-free drink", 2, "it avoids the sugar load of a full-sugar soft drink"))
    elif context == "tea/coffee":
        factors.append(factor("lighter_drink", "Light drink option", 4, "it is low in sugar and energy on its own"))
    elif signals.meal_balance_support == 3:
        factors.append(factor("meal_balance_good", "Balanced option", 6, "this can fit well into a balanced meal"))
    elif signals.meal_balance_support == 0 and not drink_like:
        factors.append(factor("meal_balance_low", "Low meal balance", -4, "on its own it is less balanced"))
    return factors


def _diabetes_control_factors(signals: NutritionSignals, context: str):
    factors = []
    drink_contexts = {
        "water",
        "diet soft drink",
        "sugary soft drink",
        "tea/coffee",
        "milk-based drink",
        "fruit juice",
    }
    drink_like = context in drink_contexts

    if signals.glycaemic_impact == 0:
        factors.append(factor("glycaemic_low", "Lower glycaemic impact", 14, "it is more likely to support steadier blood sugar"))
    elif signals.glycaemic_impact == 1:
        factors.append(factor("glycaemic_mid_low", "Moderate glycaemic impact", 8, "it may be gentler than a refined option"))
    elif signals.glycaemic_impact == 3:
        factors.append(factor("glycaemic_high", "Higher glycaemic impact", -12, "it may raise blood sugar more quickly"))

    if signals.fibre_level >= 3:
        factors.append(factor("fibre_high", "High fibre", 10, "fibre often helps slow things down"))
    elif signals.fibre_level == 2:
        factors.append(factor("fibre_medium", "Useful fibre", 6, "the fibre content gives a bit more support"))
    elif signals.fibre_level == 0 and not drink_like:
        factors.append(factor("fibre_low", "Low fibre", -8, "there is not much fibre to slow absorption"))

    if signals.protein_level >= 2:
        points = 8 if signals.protein_level == 3 else 4
        factors.append(factor("protein", "Protein support", points, "protein can help make a meal feel steadier"))
    if signals.legume_presence == 3:
        factors.append(factor("legumes", "Legume content", 6, "beans or pulses can be helpful here"))
    if signals.wholegrain_presence >= 2:
        factors.append(factor("wholegrain", "Wholegrain support", 4, "wholegrain ingredients are often a better carbohydrate choice"))
    if context == "water":
        factors.append(factor("hydration", "Sugar-free hydration", 14, "it hydrates without adding sugar or carbohydrate load"))
    elif context == "diet soft drink":
        factors.append(factor("sugar_free", "Sugar-free drink", 12, "it is a much steadier choice than a sugary soft drink"))
    elif context == "tea/coffee":
        factors.append(factor("lighter_drink", "Low-sugar drink", 10, "it is low in sugar and unlikely to push blood sugar up quickly"))
    elif context == "fruit juice":
        factors.append(factor("juice_caution", "Juice sugars", -4, "liquid fruit sugars can still push blood sugar up fairly quickly"))
    if signals.liquid_sugar:
        factors.append(factor("liquid_sugar", "Liquid sugar", -12, "sugary drinks can push blood sugar up quickly"))
    if signals.added_sugar_level >= 2:
        points = -10 if signals.added_sugar_level == 3 else -6
        factors.append(factor("added_sugar", "Added sugar", points, "added sugar makes this less supportive"))
    if signals.carb_quality <= 1 and not drink_like:
        points = -10 if signals.carb_quality == 0 else -6
        factors.append(factor("carb_quality", "Carbohydrate quality", points, "the carbohydrate quality is likely on the refined side"))
    if signals.portion_energy_density >= 2 and context not in {"water", "diet soft drink", "tea/coffee"}:
        points = -6 if signals.portion_energy_density == 3 else -3
        factors.append(factor("portion_load", "Portion load", points, "the usual portion can be quite heavy"))
    if signals.meal_balance_support == 0 and not drink_like:
        factors.append(factor("meal_balance_low", "Low meal balance", -4, "it may be less balanced on its own"))
    return factors


def _clamp(value: int) -> int:
    return max(0, min(100, value))
