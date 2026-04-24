from fastapi import APIRouter

from app.schemas.score import HealthResponse
from app.services.gemini.client import GeminiClient
from app.services.internal_profiles.loader import load_profiles

router = APIRouter(tags=["health"])


@router.get("/health", response_model=HealthResponse)
async def health_check() -> HealthResponse:
    return HealthResponse(
        gemini_configured=GeminiClient().configured,
        profiles_loaded=len(load_profiles()),
    )
