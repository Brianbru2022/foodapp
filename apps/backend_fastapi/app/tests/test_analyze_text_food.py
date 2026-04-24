from fastapi.testclient import TestClient

from app.main import app
from app.schemas.analyze import (
    ExtractedNutrition,
    GeminiBrandedProductLookup,
    GeminiFoodHint,
    GeminiTextFoodInterpretation,
)
from app.schemas.common import BrandedSourceType, MatchExactness
from app.services.gemini.client import GeminiClient
from app.services.openfoodfacts.client import OpenFoodFactsClient
from app.schemas.openfoodfacts import OpenFoodFactsProduct


client = TestClient(app)


def test_analyze_text_food_falls_back_when_gemini_payload_is_invalid(monkeypatch) -> None:
    async def fake_call(self, user_text: str, meal_type: str | None) -> dict:
        return {
            "candidates": [
                {
                    "content": {
                        "parts": [
                            {
                                "text": '{"normalized_text":"toast","likely_foods":[{"label":"toast","aliases":["toast"],"confidence":0.9,"likely_portion_labels":["1 slice"],"notes":[],"unexpected_field":"bad"}],"uncertainty_notes":[],"clarifying_question":"Which of these is closest?"}'
                            }
                        ]
                    }
                }
            ]
        }

    monkeypatch.setattr(GeminiClient, "configured", property(lambda self: True))
    monkeypatch.setattr(GeminiClient, "_call_gemini", fake_call)

    response = client.post("/analyze/text-food", json={"text": "toast", "locale": "en-GB"})
    assert response.status_code == 200
    body = response.json()
    assert body["needs_user_confirmation"] is True
    assert len(body["candidates"]) >= 1
    assert any("toast" in candidate["display_name"].lower() for candidate in body["candidates"])


def test_ambiguous_toast_always_requires_confirmation(monkeypatch) -> None:
    monkeypatch.setattr(GeminiClient, "configured", property(lambda self: False))
    response = client.post("/analyze/text-food", json={"text": "toast", "locale": "en-GB"})
    assert response.status_code == 200
    body = response.json()
    assert body["needs_user_confirmation"] is True
    assert all(candidate["requires_confirmation"] is True for candidate in body["candidates"])


def test_analyze_text_food_handles_latte(monkeypatch) -> None:
    monkeypatch.setattr(GeminiClient, "configured", property(lambda self: False))
    response = client.post("/analyze/text-food", json={"text": "large latte", "meal_type": "drink", "locale": "en-GB"})
    assert response.status_code == 200
    labels = [candidate["display_name"].lower() for candidate in response.json()["candidates"]]
    assert any("latte" in label for label in labels)


def test_branded_packaged_foods_return_openfoodfacts_candidates(monkeypatch) -> None:
    async def no_web_lookup(
        self,
        *,
        user_text: str,
        hint: GeminiFoodHint,
    ) -> GeminiBrandedProductLookup | None:
        return None

    async def fake_search(
        self,
        query: str,
        *,
        brand_name: str | None = None,
        limit: int = 4,
    ) -> list[OpenFoodFactsProduct]:
        return [
            OpenFoodFactsProduct(
                code="5449000000996",
                product_name="Zero Sugar",
                brand_name="Coca-Cola",
                quantity="330 ml can",
                serving_size="330 ml",
                serving_quantity_g=330,
                categories_tags=["en:beverages", "en:colas"],
                labels_tags=[],
                nova_group=4,
                energy_kcal_100g=0.5,
                sugars_100g=0,
                fibre_100g=0,
                protein_100g=0,
                carbohydrates_100g=0,
                saturated_fat_100g=0,
                salt_100g=0.02,
            )
        ]

    monkeypatch.setattr(GeminiClient, "lookup_branded_product", no_web_lookup)
    monkeypatch.setattr(OpenFoodFactsClient, "search_products", fake_search)

    response = client.post(
        "/analyze/text-food",
        json={"text": "Coca-Cola Zero", "meal_type": "drink", "locale": "en-GB"},
    )

    assert response.status_code == 200
    first_candidate = response.json()["candidates"][0]
    assert first_candidate["source_type"] == "openfoodfacts"
    assert first_candidate["branded_vs_generic"] == "branded"
    assert first_candidate["matched_brand_name"] == "Coca-Cola"
    assert first_candidate["requires_confirmation"] is True


def test_branded_food_prefers_gemini_official_source(monkeypatch) -> None:
    async def fake_lookup(
        self,
        *,
        user_text: str,
        hint: GeminiFoodHint,
    ) -> GeminiBrandedProductLookup | None:
        return GeminiBrandedProductLookup(
            product_name="Tuna Sub Roll",
            brand_name="Tesco",
            pack_size="1 pack (210 g)",
            serving_size="1 pack (210 g)",
            nutrition_per_100g=ExtractedNutrition(
                energy_kcal=218,
                fat_g=8.6,
                saturates_g=1.2,
                carbohydrates_g=24.0,
                sugars_g=3.2,
                fibre_g=2.4,
                protein_g=10.8,
                salt_g=0.98,
            ),
            nutrition_per_pack_or_serving=ExtractedNutrition(
                energy_kcal=458,
                fat_g=18.1,
                saturates_g=2.5,
                carbohydrates_g=50.4,
                sugars_g=6.7,
                fibre_g=5.0,
                protein_g=22.7,
                salt_g=2.05,
            ),
            source_url="https://www.tesco.com/groceries/en-GB/products/123456789",
            source_type=BrandedSourceType.RETAILER,
            exactness=MatchExactness.EXACT,
            confidence=0.88,
            requires_confirmation=True,
            notes=["Nutrition was visible on the retailer product page."],
        )

    async def no_results(
        self,
        query: str,
        *,
        brand_name: str | None = None,
        limit: int = 4,
    ) -> list[OpenFoodFactsProduct]:
        return []

    monkeypatch.setattr(GeminiClient, "lookup_branded_product", fake_lookup)
    monkeypatch.setattr(OpenFoodFactsClient, "search_products", no_results)

    response = client.post(
        "/analyze/text-food",
        json={"text": "Tesco tuna sub roll", "meal_type": "lunch", "locale": "en-GB"},
    )

    assert response.status_code == 200
    first_candidate = response.json()["candidates"][0]
    assert first_candidate["source_type"] == "gemini_grounded"
    assert first_candidate["source_detail_type"] == "retailer"
    assert first_candidate["source_url"] == "https://www.tesco.com/groceries/en-GB/products/123456789"
    assert first_candidate["exactness"] == "exact"
    assert first_candidate["matched_brand_name"] == "Tesco"


def test_coop_tuna_crunch_sub_roll_keeps_branded_candidate_ahead_of_generic(monkeypatch) -> None:
    async def fake_interpret(
        self,
        user_text: str,
        meal_type: str | None,
    ) -> GeminiTextFoodInterpretation:
        return GeminiTextFoodInterpretation(
            normalized_text="Co-op Tuna Crunch Sub Roll",
            likely_foods=[
                GeminiFoodHint(
                    label="Co-op Tuna Crunch Sub Roll",
                    aliases=["Tuna Crunch Sub Roll", "Co-op tuna sandwich"],
                    confidence=0.97,
                    brand_name="Co-op",
                    likely_branded=True,
                    likely_portion_labels=["1 sub roll", "1 pack"],
                    notes=["Looks like a Co-op prepared lunch product."],
                )
            ],
            uncertainty_notes=["Please confirm the closest option before saving."],
            clarifying_question="Which of these is closest?",
        )

    async def fake_lookup(
        self,
        *,
        user_text: str,
        hint: GeminiFoodHint,
    ) -> GeminiBrandedProductLookup | None:
        return GeminiBrandedProductLookup(
            product_name="Tuna Crunch Sub Roll",
            brand_name="Co-op",
            pack_size="1 pack (182 g)",
            serving_size="1 serving (182 g)",
            nutrition_per_100g=ExtractedNutrition(
                energy_kcal=220,
                fat_g=9.1,
                saturates_g=1.4,
                carbohydrates_g=22.0,
                sugars_g=2.8,
                fibre_g=2.1,
                protein_g=11.5,
                salt_g=0.95,
            ),
            nutrition_per_pack_or_serving=ExtractedNutrition(
                energy_kcal=400,
                fat_g=16.6,
                saturates_g=2.5,
                carbohydrates_g=40.0,
                sugars_g=5.1,
                fibre_g=3.8,
                protein_g=20.9,
                salt_g=1.73,
            ),
            source_url="https://www.coop.co.uk/products/co-op-tuna-crunch-sub-roll",
            source_type=BrandedSourceType.RETAILER,
            exactness=MatchExactness.EXACT,
            confidence=0.89,
            requires_confirmation=True,
            notes=["Nutrition data sourced from official Co-op product listing."],
        )

    async def no_results(
        self,
        query: str,
        *,
        brand_name: str | None = None,
        limit: int = 4,
    ) -> list[OpenFoodFactsProduct]:
        return []

    monkeypatch.setattr(GeminiClient, "interpret_text_food", fake_interpret)
    monkeypatch.setattr(GeminiClient, "lookup_branded_product", fake_lookup)
    monkeypatch.setattr(OpenFoodFactsClient, "search_products", no_results)

    response = client.post(
        "/analyze/text-food",
        json={"text": "Co-op Tuna Crunch Sub Roll", "meal_type": "lunch", "locale": "en-GB"},
    )

    assert response.status_code == 200
    candidates = response.json()["candidates"]
    assert candidates
    assert any(
        candidate["source_type"] == "gemini_grounded"
        and candidate["branded_vs_generic"] == "branded"
        and candidate["matched_brand_name"] == "Co-op"
        for candidate in candidates
    )
    top_candidate = candidates[0]
    assert top_candidate["source_type"] == "gemini_grounded"
    assert top_candidate["branded_vs_generic"] == "branded"
    assert top_candidate["matched_brand_name"] == "Co-op"
    assert top_candidate["display_name"].lower().startswith("co-op tuna crunch sub roll")


def test_unmatched_branded_food_returns_gemini_grounded_candidate(monkeypatch) -> None:
    async def fake_interpret(
        self,
        user_text: str,
        meal_type: str | None,
    ) -> GeminiTextFoodInterpretation:
        return GeminiTextFoodInterpretation(
            normalized_text="tuna sub roll",
            likely_foods=[
                GeminiFoodHint(
                    label="tuna sub roll",
                    aliases=["sub roll", "tuna roll"],
                    confidence=0.78,
                    brand_name=None,
                    likely_branded=True,
                    likely_portion_labels=["1 roll"],
                    notes=["This sounds like a packaged or prepared branded item."],
                )
            ],
            uncertainty_notes=["Please confirm the closest option before saving."],
            clarifying_question="Which of these is closest?",
        )

    async def no_results(
        self,
        query: str,
        *,
        brand_name: str | None = None,
        limit: int = 4,
    ) -> list[OpenFoodFactsProduct]:
        return []

    async def no_lookup(
        self,
        *,
        user_text: str,
        hint: GeminiFoodHint,
    ) -> GeminiBrandedProductLookup | None:
        return None

    monkeypatch.setattr(GeminiClient, "interpret_text_food", fake_interpret)
    monkeypatch.setattr(GeminiClient, "lookup_branded_product", no_lookup)
    monkeypatch.setattr(OpenFoodFactsClient, "search_products", no_results)

    response = client.post(
        "/analyze/text-food",
        json={"text": "tuna sub roll", "meal_type": "lunch", "locale": "en-GB"},
    )

    assert response.status_code == 200
    first_candidate = response.json()["candidates"][0]
    assert first_candidate["source_type"] == "gemini_grounded"
    assert first_candidate["display_name"].lower() == "tuna sub roll"
    assert first_candidate["requires_confirmation"] is True
    assert first_candidate["nutrition_hints"]
