from uuid import uuid4

from fastapi import APIRouter

from app.schemas.analyze import AnalyzeTextFoodRequest, AnalyzeTextFoodResponse
from app.services.food_resolution.profile_matcher import resolve_candidates
from app.services.gemini.client import GeminiClient
from app.services.internal_profiles.loader import load_profiles

router = APIRouter(prefix="/analyze", tags=["analyze"])


@router.post("/text-food", response_model=AnalyzeTextFoodResponse)
async def analyze_text_food(payload: AnalyzeTextFoodRequest) -> AnalyzeTextFoodResponse:
    interpretation = await GeminiClient().interpret_text_food(payload.text, payload.meal_type.value if payload.meal_type else None)
    candidates = await resolve_candidates(interpretation.likely_foods, load_profiles(), payload.text)
    return AnalyzeTextFoodResponse(
        analysis_id=str(uuid4()),
        original_input=payload.text,
        needs_user_confirmation=True,
        clarifying_question=interpretation.clarifying_question or "Which of these is closest?",
        candidates=candidates,
        uncertainty_notes=interpretation.uncertainty_notes or ["Please confirm the food and portion before saving."],
    )
