from collections.abc import Iterable

from app.schemas.food_profiles import ResolvedFoodProfile

_REGISTERED_PROFILES: dict[str, ResolvedFoodProfile] = {}


def register_profiles(profiles: Iterable[ResolvedFoodProfile]) -> None:
    for profile in profiles:
        _REGISTERED_PROFILES[profile.profile_id] = profile


def get_registered_profile(profile_id: str) -> ResolvedFoodProfile | None:
    return _REGISTERED_PROFILES.get(profile_id)
