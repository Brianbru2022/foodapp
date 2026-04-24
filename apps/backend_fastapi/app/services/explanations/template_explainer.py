from app.schemas.common import ScoreFactor, ScoringFactorBreakdown
from app.schemas.food_profiles import ResolvedFoodProfile
from app.services.explanations.food_context import classify_food_context


def build_explanation(
    profile: ResolvedFoodProfile,
    factors: ScoringFactorBreakdown,
) -> str:
    context = classify_food_context(profile)
    category_explanation = _context_explanation(context, factors)
    if category_explanation:
        return category_explanation

    healthy_positive = _top_reasons(factors.healthy_eating_factors, positive=True)
    diabetes_caution = _top_reasons(factors.diabetes_control_factors, positive=False)

    healthy_sentence = (
        f"This scored better for healthy eating because {healthy_positive}."
        if healthy_positive
        else "This landed around the middle for healthy eating."
    )
    diabetes_sentence = (
        f"It scored lower for diabetes control because {diabetes_caution}."
        if diabetes_caution
        else "For diabetes control, it looked reasonably supportive overall."
    )
    return f"{healthy_sentence} {diabetes_sentence}"


def build_axis_comments(
    profile: ResolvedFoodProfile,
    factors: ScoringFactorBreakdown,
) -> tuple[str, str]:
    context = classify_food_context(profile)
    healthy_positive = _top_reason_labels(factors.healthy_eating_factors, positive=True)
    healthy_caution = _top_reason_labels(factors.healthy_eating_factors, positive=False)
    diabetes_positive = _top_reason_labels(factors.diabetes_control_factors, positive=True)
    diabetes_caution = _top_reason_labels(factors.diabetes_control_factors, positive=False)

    if context == "water":
        return (
            "A strong everyday drink choice because it hydrates without sugar, calories, or carbohydrate load.",
            "Very supportive here because it hydrates without sugar or carbohydrate load.",
        )
    if context == "diet soft drink":
        return (
            "Mixed overall because it avoids sugar, but it still works better as an occasional soft drink than a hydration-first choice.",
            "Better than a sugary soft drink because it is sugar-free and less likely to push blood sugar up quickly.",
        )
    if context == "sugary soft drink":
        return (
            "Lower overall because it adds sugar quickly without offering much everyday benefit.",
            "Lower here because sugary drinks can raise blood sugar quickly.",
        )
    if context == "tea/coffee":
        return (
            "Fairly neutral overall as a drink, especially when sugar and extras stay low.",
            "Usually supportive because it is low in sugar on its own.",
        )
    if context == "milk-based drink":
        return (
            "Mixed overall because it can add some protein, but it is still a drink rather than a balanced meal.",
            "Often steadier than a sugary drink, especially when it is unsweetened.",
        )
    if context == "fruit juice":
        return (
            "Mixed overall because it is still a drink with limited fibre compared with whole fruit.",
            "Weaker here because juice sugars are in liquid form and can be absorbed more quickly.",
        )

    healthy = _generic_axis_comment(
        axis_label="Healthy Eating",
        positive=healthy_positive,
        caution=healthy_caution,
    )
    diabetes = _generic_axis_comment(
        axis_label="Diabetes Control",
        positive=diabetes_positive,
        caution=diabetes_caution,
    )
    return healthy, diabetes


def _context_explanation(
    context: str,
    factors: ScoringFactorBreakdown,
) -> str | None:
    if context == "water":
        return (
            "This scores well because it hydrates without sugar and has no glycaemic load. "
            "It is a very supportive everyday drink choice because it keeps things simple and does not add anything likely to push blood sugar up."
        )
    if context == "diet soft drink":
        return (
            "This scores better for diabetes control than a full-sugar soft drink because it is sugar-free "
            "and less likely to push blood sugar up quickly. For healthy eating, it sits more in the middle: "
            "the main positive is choosing it instead of a sugary version, but it still works better as an occasional soft drink than an everyday hydration-first choice."
        )
    if context == "sugary soft drink":
        return (
            "This scores lower for diabetes control because sugary drinks can raise blood sugar quickly and add a fast liquid sugar load. "
            "For healthy eating, it is better treated as an occasional drink rather than an everyday choice."
        )
    if context == "fruit juice":
        return (
            "This may feel lighter than a fizzy drink, but it still acts more like a sugary drink than whole fruit "
            "because the sugars are in liquid form and there is very little fibre left. It can fit occasionally, "
            "but it is usually less supportive than eating the fruit itself."
        )
    if context == "tea/coffee":
        return (
            "This is fairly neutral overall because it is low in sugar and energy on its own, which helps diabetes control. "
            "It is not really a source of fibre or meal balance, but it can be a sensible everyday drink when you keep extras low."
        )
    if context == "milk-based drink":
        positive = _top_reason_labels(factors.diabetes_control_factors, positive=True)
        positive_text = f" It does get some support from {positive}." if positive else ""
        return (
            "This is usually steadier than a sugary drink because the milk content can add some protein and slow things down a bit."
            f"{positive_text} It still works better as a drink than as a balanced meal, especially in larger sizes or when sweetened."
        )
    if context == "whole fruit":
        return (
            "This scores well because whole fruit brings fibre and is usually gentler than juice or sweets. "
            "It is still a carbohydrate-containing food, so pairing it with yoghurt or nuts can make it feel more balanced."
        )
    if context == "yoghurt":
        return (
            "This gets support from its protein and can work well as a snack or part of breakfast. "
            "The main thing to watch is how sweetened it is, because flavoured versions can vary quite a bit."
        )
    if context == "crisps/snack food":
        return (
            "This scores lower because snack foods like this are usually more processed and fairly energy dense for the portion. "
            "They can fit occasionally, but they are not doing much to support fibre, protein, or overall meal balance."
        )
    if context == "sandwich":
        return (
            "This sits in the middle as a practical meal option. The main difference comes from the bread quality, the filling, "
            "and whether there is anything like salad or extra fibre to make it feel more balanced."
        )
    if context == "dessert/sweet treat":
        return (
            "This scores lower because sweet treats tend to be higher in added sugar and are not especially filling or balanced. "
            "They can fit now and then, but they are usually better treated as an occasional extra rather than a supportive staple."
        )
    if context == "condiment":
        return (
            "This is better thought of as a topping or extra than as a main food. The score mostly reflects what it adds, "
            "such as sugar, saturated fat, or extra energy, rather than it being a balanced food on its own."
        )
    return None


def _top_reasons(factors: list[ScoreFactor], positive: bool) -> str:
    relevant = [factor.reason.lower().rstrip(".") for factor in factors if (factor.points > 0) == positive]
    if not relevant:
        return ""
    return " and ".join(relevant[:2])


def _top_reason_labels(factors: list[ScoreFactor], positive: bool) -> str:
    relevant = [factor.label.lower() for factor in factors if (factor.points > 0) == positive]
    if not relevant:
        return ""
    return " and ".join(relevant[:2])


def _generic_axis_comment(
    *,
    axis_label: str,
    positive: str,
    caution: str,
) -> str:
    if positive and caution:
        return f"{axis_label} looks mixed here. The support comes from {positive}, but it is held back by {caution}."
    if positive:
        return f"{axis_label} looks stronger here because of {positive}."
    if caution:
        return f"{axis_label} looks weaker here because of {caution}."
    return f"{axis_label} sits around the middle here."
