import json
from functools import lru_cache
from pathlib import Path

from app.core.settings import get_settings
from app.schemas.food_profiles import ResolvedFoodProfile


@lru_cache
def load_profiles() -> list[ResolvedFoodProfile]:
    seed_path = Path(get_settings().seed_profiles_path)
    data = json.loads(seed_path.read_text(encoding="utf-8"))
    return [ResolvedFoodProfile.model_validate(item) for item in data]


@lru_cache
def load_profiles_by_id() -> dict[str, ResolvedFoodProfile]:
    return {profile.profile_id: profile for profile in load_profiles()}
