from functools import lru_cache
from pathlib import Path

from pydantic_settings import BaseSettings, SettingsConfigDict


class Settings(BaseSettings):
    app_name: str = "Healthy Food Tracker Backend"
    app_env: str = "development"
    host: str = "127.0.0.1"
    port: int = 8000
    gemini_api_key: str = ""
    gemini_model: str = "gemini-2.5-flash"
    request_timeout_seconds: float = 45.0
    seed_profiles_path: str = str(
        Path(__file__).resolve().parents[1] / "services" / "internal_profiles" / "seed_profiles.json"
    )

    model_config = SettingsConfigDict(
        env_file=".env",
        env_file_encoding="utf-8",
        extra="ignore",
    )


@lru_cache
def get_settings() -> Settings:
    return Settings()
