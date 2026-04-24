from app.schemas.common import PortionOption
from app.schemas.food_profiles import ResolvedFoodProfile


def choose_portion_options(profile: ResolvedFoodProfile, likely_portion_labels: list[str]) -> list[PortionOption]:
    requested = {label.strip().lower() for label in likely_portion_labels if label.strip()}
    if not requested:
        return profile.default_uk_portions

    ordered: list[PortionOption] = []
    seen: set[str] = set()
    for option in profile.default_uk_portions:
        key = option.label.lower()
        if key in requested:
            ordered.append(option)
            seen.add(key)
    for option in profile.default_uk_portions:
        key = option.label.lower()
        if key not in seen:
            ordered.append(option)
    return ordered
