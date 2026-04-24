from app.schemas.common import Impact, ScoreFactor, ScoringFactorBreakdown


def factor(key: str, label: str, points: int, reason: str) -> ScoreFactor:
    if points > 0:
        impact = Impact.POSITIVE
    elif points < 0:
        impact = Impact.NEGATIVE
    else:
        impact = Impact.NEUTRAL
    return ScoreFactor(key=key, label=label, impact=impact, points=points, reason=reason)


def breakdown(
    healthy_eating_factors: list[ScoreFactor],
    diabetes_control_factors: list[ScoreFactor],
) -> ScoringFactorBreakdown:
    return ScoringFactorBreakdown(
        healthy_eating_factors=healthy_eating_factors,
        diabetes_control_factors=diabetes_control_factors,
    )
