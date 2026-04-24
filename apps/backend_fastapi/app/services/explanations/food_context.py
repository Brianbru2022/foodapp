from app.schemas.food_profiles import ResolvedFoodProfile


def classify_food_context(profile: ResolvedFoodProfile) -> str:
    text = _profile_text(profile)
    tags = set(profile.tags)
    category = profile.category.lower()

    if "water" in text:
        return "water"
    if any(word in text for word in ["diet", "zero sugar", "zero", "sugar free", "sugar-free"]):
        if "drink" in text or "cola" in text or "irn-bru" in text or "soda" in text:
            return "diet soft drink"
    if profile.nutrition_signals.liquid_sugar and (
        "drink" in category
        or "drink" in tags
        or any(word in text for word in ["cola", "soft drink", "fizzy", "soda"])
    ):
        return "sugary soft drink"
    if "juice" in text:
        return "fruit juice"
    if any(word in text for word in ["latte", "cappuccino", "milkshake", "hot chocolate"]):
        return "milk-based drink"
    if any(word in text for word in ["tea", "coffee", "americano", "espresso"]):
        return "tea/coffee"
    if "fruit" in category or "fruit" in tags:
        return "whole fruit"
    if "yoghurt" in text or "yogurt" in text:
        return "yoghurt"
    if any(word in text for word in ["crisps", "popcorn", "snack"]) or "snack" in tags:
        return "crisps/snack food"
    if any(word in text for word in ["sandwich", "roll", "sub", "baguette"]) or "sandwich" in tags:
        return "sandwich"
    if any(word in text for word in ["biscuit", "cookie", "cake", "dessert", "sweet treat", "chocolate"]):
        return "dessert/sweet treat"
    if any(word in text for word in ["jam", "marmalade", "butter", "spread", "sauce", "condiment"]) or category in {
        "spreads",
        "condiments",
    }:
        return "condiment"
    if any(word in category for word in ["meal", "ready meal", "takeaway", "potatoes"]) or "meal" in tags:
        return "mixed meal"
    return "mixed meal"


def _profile_text(profile: ResolvedFoodProfile) -> str:
    parts = [
        profile.display_name,
        profile.canonical_name,
        profile.category,
        *profile.uk_food_aliases,
        *profile.tags,
    ]
    return " ".join(parts).lower()
