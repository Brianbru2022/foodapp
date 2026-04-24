from app.schemas.common import DailyCategoryRating, RatingLabel
from app.schemas.score import DailySummaryResponse, ScoredFoodResult


def build_daily_summary(entries: list[ScoredFoodResult]) -> DailySummaryResponse:
    total = len(entries)
    if total == 0:
        categories = [
            DailyCategoryRating(
                category=category,
                rating_label=RatingLabel.FAIR,
                explanation="Log a few foods today and this will build into a clearer picture.",
            )
            for category in _category_names()
        ]
        return DailySummaryResponse(
            average_healthy_eating_score=0,
            average_diabetes_control_score=0,
            total_foods_logged=0,
            category_ratings=categories,
        )

    average_healthy = round(sum(item.healthy_eating_score for item in entries) / total)
    average_diabetes = round(sum(item.diabetes_control_score for item in entries) / total)

    category_ratings = [
        _blood_sugar_friendliness(entries, average_diabetes),
        _fibre_quality(entries),
        _protein_support(entries),
        _carb_quality(entries),
        _ultra_processed_load(entries),
        _portion_balance(entries),
        _overall_pattern(entries, average_healthy),
    ]

    return DailySummaryResponse(
        average_healthy_eating_score=average_healthy,
        average_diabetes_control_score=average_diabetes,
        total_foods_logged=total,
        category_ratings=category_ratings,
    )


def _blood_sugar_friendliness(entries: list[ScoredFoodResult], average_diabetes: int) -> DailyCategoryRating:
    penalty = sum(1 for item in entries if item.nutrition_signals.liquid_sugar or item.nutrition_signals.glycaemic_impact == 3) * 6
    score = max(0, average_diabetes - penalty)
    return _rating("Blood Sugar Friendliness", score, "today's choices were more supportive of steadier blood sugar", "a few foods today may have pushed blood sugar up more quickly")


def _fibre_quality(entries: list[ScoredFoodResult]) -> DailyCategoryRating:
    strong = sum(1 for item in entries if item.nutrition_signals.fibre_level >= 2)
    score = round((strong / len(entries)) * 100)
    return _rating("Fibre Quality", score, "you included plenty of fibre-supportive foods", "adding more wholegrain, fruit, veg, or beans could lift this")


def _protein_support(entries: list[ScoredFoodResult]) -> DailyCategoryRating:
    strong = sum(1 for item in entries if item.nutrition_signals.protein_level >= 2)
    score = round((strong / len(entries)) * 100)
    return _rating("Protein Support", score, "your meals had solid protein support", "one more protein-containing choice could make the day feel steadier")


def _carb_quality(entries: list[ScoredFoodResult]) -> DailyCategoryRating:
    strong = sum(
        1 for item in entries if item.nutrition_signals.carb_quality >= 2 and item.nutrition_signals.wholegrain_presence >= 1
    )
    score = round((strong / len(entries)) * 100)
    return _rating("Carb Quality", score, "the day leaned towards better carbohydrate choices", "swapping one refined carbohydrate for a wholegrain option would help")


def _ultra_processed_load(entries: list[ScoredFoodResult]) -> DailyCategoryRating:
    processed = sum(1 for item in entries if item.nutrition_signals.processing_level >= 2)
    score = round((1 - (processed / len(entries))) * 100)
    return _rating("Ultra-Processed Load", score, "the day stayed fairly light on ultra-processed foods", "cutting back on one processed snack or drink would improve this")


def _portion_balance(entries: list[ScoredFoodResult]) -> DailyCategoryRating:
    heavy = sum(1 for item in entries if item.nutrition_signals.portion_energy_density >= 2)
    score = round((1 - (heavy / len(entries))) * 100)
    return _rating("Portion Balance", score, "portion sizes looked fairly balanced overall", "a slightly lighter portion in one place could improve the balance")


def _overall_pattern(entries: list[ScoredFoodResult], average_healthy: int) -> DailyCategoryRating:
    diversity = len({tag for entry in entries for tag in entry.tags})
    balance_hits = sum(1 for entry in entries if entry.nutrition_signals.meal_balance_support >= 2)
    score = min(100, average_healthy + min(12, diversity) + (balance_hits * 2))
    return _rating("Overall Healthy Eating Pattern", score, "you are building a supportive overall pattern", "one more balanced meal or snack would strengthen the day")


def _rating(category: str, score: int, positive_text: str, weaker_text: str) -> DailyCategoryRating:
    label = _label_for_score(score)
    explanation = (
        f"{label.value} — {positive_text}."
        if score >= 70
        else f"{label.value} — {weaker_text}."
    )
    return DailyCategoryRating(category=category, rating_label=label, explanation=explanation)


def _label_for_score(score: int) -> RatingLabel:
    if score >= 85:
        return RatingLabel.EXCELLENT
    if score >= 70:
        return RatingLabel.GOOD
    if score >= 55:
        return RatingLabel.FAIR
    if score >= 40:
        return RatingLabel.NEEDS_WORK
    return RatingLabel.POOR


def _category_names() -> list[str]:
    return [
        "Blood Sugar Friendliness",
        "Fibre Quality",
        "Protein Support",
        "Carb Quality",
        "Ultra-Processed Load",
        "Portion Balance",
        "Overall Healthy Eating Pattern",
    ]
