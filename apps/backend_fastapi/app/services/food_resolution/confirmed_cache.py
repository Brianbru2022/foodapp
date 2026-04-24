from collections.abc import Iterable
from copy import deepcopy

from app.schemas.analyze import FoodCandidate
from app.schemas.food_profiles import ResolvedFoodProfile
from app.services.food_resolution.alias_normalizer import normalise_text

_CONFIRMED_CANDIDATES: dict[str, list[FoodCandidate]] = {}
_CONFIRMED_PROFILES: dict[str, ResolvedFoodProfile] = {}


def register_confirmed_resolution(
    *,
    original_input: str,
    candidate: FoodCandidate,
    profile: ResolvedFoodProfile,
) -> None:
    key = _cache_key(original_input)
    _CONFIRMED_PROFILES[profile.profile_id] = profile
    existing = _CONFIRMED_CANDIDATES.get(key, [])
    deduped = [candidate, *[item for item in existing if item.profile_id != candidate.profile_id]]
    _CONFIRMED_CANDIDATES[key] = deduped[:4]


def get_confirmed_candidates(original_input: str) -> list[FoodCandidate]:
    key = _cache_key(original_input)
    return [deepcopy(candidate) for candidate in _CONFIRMED_CANDIDATES.get(key, [])]


def get_confirmed_profile(profile_id: str) -> ResolvedFoodProfile | None:
    profile = _CONFIRMED_PROFILES.get(profile_id)
    return deepcopy(profile) if profile is not None else None


def register_confirmed_profiles(profiles: Iterable[ResolvedFoodProfile]) -> None:
    for profile in profiles:
        _CONFIRMED_PROFILES[profile.profile_id] = profile


def _cache_key(value: str) -> str:
    return normalise_text(value)
