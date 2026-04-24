from app.schemas.food_profiles import ResolvedFoodProfile
from app.services.explanations.food_context import classify_food_context


def choose_alternative(profile: ResolvedFoodProfile) -> str | None:
    context = classify_food_context(profile)

    if context == "water":
        return "This is already one of the simplest drink choices."
    if context == "diet soft drink":
        return (
            "Water, sparkling water, or a no-added-sugar drink would keep this even simpler. "
            "A diet soft drink can also be fine occasionally."
        )
    if context == "sugary soft drink":
        return "A diet version, water, or sparkling water would usually be a steadier next choice."
    if context == "fruit juice":
        return "Whole fruit or a smaller juice portion would usually be more supportive."
    if context == "tea/coffee":
        return "Keeping added sugar low helps this stay one of the lighter drink choices."
    if context == "milk-based drink":
        return "A smaller unsweetened version or a plain tea or coffee would usually be lighter."
    if context == "crisps/snack food":
        return "Try nuts, yoghurt, fruit, or popcorn next time if you want a more supportive snack."
    if context == "sandwich" and "white" in profile.canonical_name:
        return "A wholegrain sandwich with some salad would usually score better."
    if context == "dessert/sweet treat":
        return "A smaller portion or a less sugary option would usually be a steadier next choice."
    if context == "condiment" and "jam" in profile.canonical_name:
        return "Try less jam on wholegrain toast, or swap to peanut butter sometimes."

    if profile.swap_suggestions:
        return profile.swap_suggestions[0]
    return None
