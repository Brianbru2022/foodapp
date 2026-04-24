import json
import logging
from json import JSONDecodeError

import httpx
from pydantic import ValidationError

from app.core.settings import get_settings
from app.schemas.analyze import (
    GeminiBrandedProductLookup,
    GeminiFoodHint,
    GeminiTextFoodInterpretation,
)
from app.schemas.food_profiles import ResolvedFoodProfile
from app.schemas.score import GeminiScoringAssessment
from app.services.food_resolution.alias_normalizer import normalise_text
from app.services.gemini.prompts import (
    branded_product_lookup_prompt,
    scoring_assessment_prompt,
    text_food_prompt,
)

logger = logging.getLogger(__name__)


class GeminiClient:
    def __init__(self) -> None:
        self.settings = get_settings()

    @property
    def configured(self) -> bool:
        return bool(self.settings.gemini_api_key)

    async def interpret_text_food(self, user_text: str, meal_type: str | None) -> GeminiTextFoodInterpretation:
        if not self.configured:
            logger.info("Gemini API key missing, using local heuristic interpretation.")
            return self._fallback_interpretation(user_text)

        try:
            logger.info(
                "Gemini text interpretation request: query=%r meal_type=%s",
                user_text,
                meal_type or "unknown",
            )
            raw_payload = await self._call_gemini(user_text, meal_type)
            logger.info(
                "Gemini text interpretation raw response: %s",
                self._summarise_raw_payload(raw_payload),
            )
            return self._parse_interpretation(raw_payload)
        except (httpx.HTTPError, KeyError, IndexError, JSONDecodeError, ValidationError, ValueError) as exc:
            logger.warning("Gemini request failed: %s", exc)
            return self._fallback_interpretation(user_text)

    async def lookup_branded_product(
        self,
        *,
        user_text: str,
        hint: GeminiFoodHint,
    ) -> GeminiBrandedProductLookup | None:
        if not self.configured:
            return None

        try:
            logger.info(
                "Gemini branded lookup request: query=%r label=%r brand=%r grounding=%s",
                user_text,
                hint.label,
                hint.brand_name,
                "enabled",
            )
            raw_payload = await self._call_gemini_branded_lookup(user_text, hint)
            logger.info(
                "Gemini branded lookup raw response: %s",
                self._summarise_raw_payload(raw_payload),
            )
            return self._parse_branded_lookup(raw_payload)
        except (httpx.HTTPError, KeyError, IndexError, JSONDecodeError, ValidationError, ValueError) as exc:
            logger.warning("Gemini branded lookup failed: %s", exc)
            return None

    async def assess_scoring(
        self,
        *,
        profile: ResolvedFoodProfile,
        original_input: str,
        meal_type: str | None,
    ) -> GeminiScoringAssessment | None:
        if not self.configured:
            return None

        try:
            logger.info(
                "Gemini scoring assessment request: food=%r source=%s context=%s",
                profile.display_name,
                profile.source_type,
                profile.food_context or "unknown",
            )
            raw_payload = await self._call_gemini_scoring_assessment(
                profile=profile,
                original_input=original_input,
                meal_type=meal_type,
            )
            logger.info(
                "Gemini scoring assessment raw response: %s",
                self._summarise_raw_payload(raw_payload),
            )
            return self._parse_scoring_assessment(raw_payload)
        except (httpx.HTTPError, KeyError, IndexError, JSONDecodeError, ValidationError, ValueError) as exc:
            logger.warning("Gemini scoring assessment failed: %s", exc)
            return None

    async def _call_gemini(self, user_text: str, meal_type: str | None) -> dict:
        url = (
            f"https://generativelanguage.googleapis.com/v1beta/models/"
            f"{self.settings.gemini_model}:generateContent?key={self.settings.gemini_api_key}"
        )
        payload = {
            "contents": [{"parts": [{"text": text_food_prompt(user_text, meal_type)}]}],
            "generationConfig": {
                "temperature": 0.1,
                "responseMimeType": "application/json",
            },
        }
        async with httpx.AsyncClient(timeout=self.settings.request_timeout_seconds) as client:
            response = await client.post(url, json=payload)
            response.raise_for_status()
            return response.json()

    async def _call_gemini_branded_lookup(self, user_text: str, hint: GeminiFoodHint) -> dict:
        url = (
            f"https://generativelanguage.googleapis.com/v1beta/models/"
            f"{self.settings.gemini_model}:generateContent?key={self.settings.gemini_api_key}"
        )
        payload = {
            "contents": [
                {
                    "parts": [
                        {
                            "text": branded_product_lookup_prompt(
                                user_text,
                                hint.label,
                                hint.brand_name,
                            )
                        }
                    ]
                }
            ],
            "tools": [{"google_search": {}}],
            "generationConfig": {
                "temperature": 0.0,
                "responseMimeType": "application/json",
            },
        }
        async with httpx.AsyncClient(timeout=self.settings.request_timeout_seconds) as client:
            response = await client.post(url, json=payload)
            response.raise_for_status()
            return response.json()

    async def _call_gemini_scoring_assessment(
        self,
        *,
        profile: ResolvedFoodProfile,
        original_input: str,
        meal_type: str | None,
    ) -> dict:
        url = (
            f"https://generativelanguage.googleapis.com/v1beta/models/"
            f"{self.settings.gemini_model}:generateContent?key={self.settings.gemini_api_key}"
        )
        payload = {
            "contents": [
                {
                    "parts": [
                        {
                            "text": scoring_assessment_prompt(
                                confirmed_food_name=profile.display_name,
                                original_input=original_input,
                                meal_type=meal_type,
                                source_type=profile.source_type,
                                branded_vs_generic=profile.branded_vs_generic,
                                matched_brand_name=profile.matched_brand_name,
                                current_context=profile.food_context,
                                current_signals=profile.nutrition_signals.model_dump(mode="json"),
                                nutrition_per_100g=(
                                    profile.nutrition_per_100g.model_dump(mode="json")
                                    if profile.nutrition_per_100g is not None
                                    else None
                                ),
                                nutrition_per_serving=(
                                    profile.nutrition_per_serving.model_dump(mode="json")
                                    if profile.nutrition_per_serving is not None
                                    else None
                                ),
                                nutrition_serving_label=profile.nutrition_serving_label,
                                tags=profile.tags,
                            )
                        }
                    ]
                }
            ],
            "generationConfig": {
                "temperature": 0.0,
                "responseMimeType": "application/json",
            },
        }
        async with httpx.AsyncClient(timeout=self.settings.request_timeout_seconds) as client:
            response = await client.post(url, json=payload)
            response.raise_for_status()
            return response.json()

    def _parse_interpretation(self, raw_payload: dict) -> GeminiTextFoodInterpretation:
        text = raw_payload["candidates"][0]["content"]["parts"][0]["text"]
        parsed = json.loads(text)
        interpretation = GeminiTextFoodInterpretation.model_validate(parsed)
        if not interpretation.likely_foods:
            raise ValueError("Gemini returned no food hints.")
        return interpretation

    def _parse_branded_lookup(self, raw_payload: dict) -> GeminiBrandedProductLookup:
        text = raw_payload["candidates"][0]["content"]["parts"][0]["text"]
        parsed = json.loads(text)
        lookup = GeminiBrandedProductLookup.model_validate(parsed)
        if not lookup.product_name:
            raise ValueError("Gemini branded lookup returned no product name.")
        return lookup

    def _parse_scoring_assessment(self, raw_payload: dict) -> GeminiScoringAssessment:
        text = raw_payload["candidates"][0]["content"]["parts"][0]["text"]
        parsed = json.loads(text)
        assessment = GeminiScoringAssessment.model_validate(parsed)
        return assessment

    def _summarise_raw_payload(self, raw_payload: dict) -> str:
        try:
            text = raw_payload["candidates"][0]["content"]["parts"][0]["text"]
        except (KeyError, IndexError, TypeError):
            return str(raw_payload)[:1200]
        return text[:1200]

    def _fallback_interpretation(self, user_text: str) -> GeminiTextFoodInterpretation:
        normalized = normalise_text(user_text)
        hints = [
            GeminiFoodHint(
                label=normalized,
                aliases=[normalized],
                confidence=0.45,
                brand_name=None,
                likely_branded=False,
                likely_portion_labels=_guess_portions(normalized),
                notes=["Using a local fallback because Gemini was unavailable."],
            )
        ]

        keyword_map = {
            "toast": ("white toast", ["toast", "white toast"], 0.64, None, False),
            "wholegrain": ("wholegrain toast", ["wholegrain toast", "brown toast"], 0.72, None, False),
            "bread": ("white bread", ["bread", "white bread"], 0.56, None, False),
            "latte": ("latte", ["coffee latte", "milky coffee"], 0.78, None, False),
            "cappuccino": ("cappuccino", ["cappuccino", "coffee"], 0.8, None, False),
            "porridge": ("porridge", ["porridge oats"], 0.8, None, False),
            "weetabix": ("Weetabix", ["weetabix", "cereal biscuit"], 0.88, "Weetabix", True),
            "cornflakes": ("cornflakes", ["cornflakes", "cereal"], 0.8, None, True),
            "banana": ("banana", ["banana"], 0.9, None, False),
            "apple": ("apple", ["apple"], 0.9, None, False),
            "orange juice": ("orange juice", ["orange juice", "juice"], 0.82, None, True),
            "tea": ("tea with milk", ["tea", "tea with milk"], 0.7, None, False),
            "beans": ("beans on toast", ["beans on toast", "toast with beans"], 0.67, None, False),
            "jacket": ("jacket potato with beans", ["jacket potato", "baked potato with beans"], 0.76, None, False),
            "fish": ("fish and chips", ["fish and chips"], 0.8, None, False),
            "curry": ("curry and rice", ["curry and rice"], 0.8, None, False),
            "sandwich": ("chicken salad sandwich", ["chicken salad sandwich"], 0.72, None, False),
            "cheese sandwich": ("cheese sandwich", ["cheese sandwich", "sandwich"], 0.82, None, False),
            "meal deal": ("meal deal lunch", ["meal deal lunch", "meal deal"], 0.78, None, True),
            "bacon": ("bacon roll", ["bacon roll", "bacon bap"], 0.78, None, False),
            "fizzy": ("sugary fizzy drink", ["fizzy drink", "soft drink"], 0.84, None, True),
            "cola": ("sugary fizzy drink", ["cola", "soft drink"], 0.84, None, True),
            "diet": ("diet fizzy drink", ["diet fizzy drink", "diet cola"], 0.86, None, True),
            "crisps": ("crisps", ["crisps"], 0.86, None, True),
            "biscuit": ("biscuits", ["biscuits"], 0.84, None, True),
            "marmalade": ("marmalade", ["marmalade"], 0.84, None, True),
            "crumpet": ("crumpets", ["crumpets", "crumpet"], 0.86, None, False),
            "packet": ("crisps", ["packet of crisps", "crisps"], 0.74, None, True),
            "yoghurt": ("yoghurt", ["yoghurt", "yogurt"], 0.84, None, True),
            "jam": ("jam", ["jam", "preserves"], 0.84, None, True),
        }

        for key, (label, aliases, confidence, brand_name, likely_branded) in keyword_map.items():
            if key in normalized:
                hints.insert(
                    0,
                    GeminiFoodHint(
                        label=label,
                        aliases=aliases,
                        confidence=confidence,
                        brand_name=brand_name,
                        likely_branded=likely_branded,
                        likely_portion_labels=_guess_portions(normalized),
                        notes=["The wording suggests this common UK food."],
                    ),
                )

        return GeminiTextFoodInterpretation(
            normalized_text=normalized,
            likely_foods=hints[:5],
            uncertainty_notes=["Please confirm which option is closest before saving."],
            clarifying_question="Which of these is closest?",
        )


def _guess_portions(text: str) -> list[str]:
    if "2 crumpets" in text:
        return ["2 crumpets", "1 crumpet"]
    if "2 slices" in text:
        return ["2 slices", "1 slice"]
    if "crumpet" in text:
        return ["1 crumpet", "2 crumpets"]
    if "slice" in text:
        return ["1 slice", "2 slices"]
    if "sandwich" in text:
        return ["1 sandwich"]
    if "bowl" in text or "porridge" in text or "weetabix" in text:
        return ["1 bowl", "small bowl"]
    if "cornflakes" in text:
        return ["1 bowl", "small bowl"]
    if "latte" in text or "coffee" in text:
        return ["1 mug", "small", "large"]
    if "cappuccino" in text:
        return ["small", "1 mug", "large"]
    if "tea" in text:
        return ["1 mug"]
    if "juice" in text:
        return ["1 glass", "small glass"]
    if "can" in text:
        return ["1 can"]
    if "packet" in text or "crisps" in text:
        return ["1 packet", "grab bag"]
    return ["1 serving"]
