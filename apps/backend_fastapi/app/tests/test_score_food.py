from fastapi.testclient import TestClient
import pytest

from app.main import app
from app.schemas.analyze import ExtractedNutrition, GeminiBrandedProductLookup, GeminiFoodHint
from app.schemas.common import BrandedSourceType, MatchExactness, NutritionSignals
from app.schemas.openfoodfacts import OpenFoodFactsProduct
from app.schemas.score import GeminiScoringAssessment
from app.services.food_resolution.candidate_registry import register_profiles
from app.services.food_resolution.gemini_grounded import build_gemini_grounded_candidate
from app.services.gemini.client import GeminiClient
from app.services.internal_profiles.loader import load_profiles_by_id
from app.services.openfoodfacts.client import OpenFoodFactsClient


client = TestClient(app)


@pytest.fixture(autouse=True)
def disable_live_scoring_assessment(monkeypatch):
    async def no_scoring_assessment(
        self,
        *,
        profile,
        original_input: str,
        meal_type: str | None,
    ):
        return None

    monkeypatch.setattr(GeminiClient, "assess_scoring", no_scoring_assessment)


def _analyse(text: str, meal_type: str = "unknown") -> dict:
    payload = {"text": text, "locale": "en-GB"}
    if meal_type != "unknown":
        payload["meal_type"] = meal_type
    response = client.post("/analyze/text-food", json=payload)
    assert response.status_code == 200
    return response.json()


def _score(candidate: dict, original_input: str, portion_index: int = 0, meal_type: str = "unknown") -> dict:
    portion = candidate["portion_options"][portion_index]
    payload = {
        "confirmed_profile_id": candidate["profile_id"],
        "confirmed_food_name": candidate["display_name"],
        "portion_label": portion["label"],
        "portion_grams_estimate": portion["grams_estimate"],
        "meal_type": meal_type,
        "original_input": original_input,
        "confidence": candidate["confidence"],
    }
    response = client.post("/score/food", json=payload)
    assert response.status_code == 200
    return response.json()["scored_food"]


def _score_profile(
    profile_id: str,
    *,
    confirmed_food_name: str,
    original_input: str,
    meal_type: str = "unknown",
) -> dict:
    profile = load_profiles_by_id()[profile_id]
    portion = profile.default_uk_portions[0]
    payload = {
        "confirmed_profile_id": profile.profile_id,
        "confirmed_food_name": confirmed_food_name,
        "portion_label": portion.label,
        "portion_grams_estimate": portion.grams_estimate,
        "meal_type": meal_type,
        "original_input": original_input,
        "confidence": 0.95,
    }
    response = client.post("/score/food", json=payload)
    assert response.status_code == 200
    return response.json()["scored_food"]


def test_score_food_is_deterministic() -> None:
    payload = {
        "confirmed_profile_id": "white_toast",
        "confirmed_food_name": "White toast",
        "portion_label": "2 slices",
        "portion_grams_estimate": 72,
        "meal_type": "breakfast",
        "original_input": "2 slices white toast",
        "confidence": 0.82,
    }
    response_one = client.post("/score/food", json=payload)
    response_two = client.post("/score/food", json=payload)
    assert response_one.status_code == 200
    assert response_one.json() == response_two.json()


def test_score_food_returns_breakdown_and_swap() -> None:
    payload = {
        "confirmed_profile_id": "sugary_fizzy_drink",
        "confirmed_food_name": "Sugary fizzy drink",
        "portion_label": "1 can",
        "portion_grams_estimate": 330,
        "meal_type": "drink",
        "original_input": "cola",
        "confidence": 0.91,
    }
    response = client.post("/score/food", json=payload)
    assert response.status_code == 200
    body = response.json()["scored_food"]
    assert body["alternative_suggestion"]
    assert body["factor_breakdown"]["diabetes_control_factors"]


def test_category_aware_drink_explanations_and_swaps() -> None:
    diet_irn_bru = _score_profile(
        "diet_fizzy_drink",
        confirmed_food_name="Diet Irn-Bru",
        original_input="Diet Irn-Bru",
        meal_type="drink",
    )
    coke_zero = _score_profile(
        "diet_fizzy_drink",
        confirmed_food_name="Coke Zero",
        original_input="Coke Zero",
        meal_type="drink",
    )
    full_sugar_cola = _score_profile(
        "sugary_fizzy_drink",
        confirmed_food_name="Full-sugar cola",
        original_input="full-sugar cola",
        meal_type="drink",
    )
    black_coffee = _score_profile(
        "coffee",
        confirmed_food_name="Black coffee",
        original_input="black coffee",
        meal_type="drink",
    )
    tea_with_milk = _score_profile(
        "tea_with_milk",
        confirmed_food_name="Tea with milk",
        original_input="tea with milk",
        meal_type="drink",
    )
    water = _score_profile(
        "water",
        confirmed_food_name="Water",
        original_input="water",
        meal_type="drink",
    )

    for body in [diet_irn_bru, coke_zero]:
        lower_explanation = body["explanation"].lower()
        lower_swap = (body["alternative_suggestion"] or "").lower()
        assert "full-sugar soft drink" in lower_explanation or "sugar-free" in lower_explanation
        assert "limited nutritional value" not in lower_explanation
        assert "nourishing" not in lower_explanation
        assert "fibre" not in lower_swap
        assert "wholegrain" not in lower_swap
        assert "cereal" not in lower_swap
        assert "hydration-first choice" in body["healthy_eating_comment"].lower() or "occasional soft drink" in body[
            "healthy_eating_comment"
        ].lower()

    assert full_sugar_cola["diabetes_control_score"] < diet_irn_bru["diabetes_control_score"]
    assert full_sugar_cola["diabetes_control_score"] < coke_zero["diabetes_control_score"]
    assert "sugary drinks can raise blood sugar quickly" in full_sugar_cola["explanation"].lower()
    assert "limited nutritional value" not in full_sugar_cola["explanation"].lower()
    assert "diet version" in (full_sugar_cola["alternative_suggestion"] or "").lower() or "water" in (
        full_sugar_cola["alternative_suggestion"] or ""
    ).lower()

    assert "low in sugar and energy on its own" in black_coffee["explanation"].lower()
    assert "fibre" not in (black_coffee["alternative_suggestion"] or "").lower()
    assert "lighter drink choices" in (tea_with_milk["alternative_suggestion"] or "").lower()
    assert "hydrates without sugar" in water["explanation"].lower()
    assert "source of nutrition" not in water["healthy_eating_comment"].lower()


def test_gemini_scoring_assessment_can_correct_zero_sugar_drink(monkeypatch) -> None:
    async def fake_scoring_assessment(
        self,
        *,
        profile,
        original_input: str,
        meal_type: str | None,
    ):
        return GeminiScoringAssessment(
            food_context="diet soft drink",
            nutrition_signals=NutritionSignals(
                fibre_level=0,
                protein_level=0,
                carb_quality=1,
                glycaemic_impact=0,
                added_sugar_level=0,
                liquid_sugar=False,
                processing_level=3,
                saturated_fat_level=0,
                vegetable_presence=0,
                wholegrain_presence=0,
                legume_presence=0,
                fruit_presence=0,
                portion_energy_density=0,
                meal_balance_support=0,
            ),
            confidence=0.92,
            assessment_notes=["This is a sugar-free soft drink rather than a mixed meal."],
        )

    monkeypatch.setattr(GeminiClient, "assess_scoring", fake_scoring_assessment)

    body = _score_profile(
        "diet_fizzy_drink",
        confirmed_food_name="Irn-Bru Xtra",
        original_input="Irn-Bru Xtra",
        meal_type="drink",
    )

    assert body["food_context"] == "diet soft drink"
    assert body["diabetes_control_score"] >= 70
    assert body["healthy_eating_comment"].lower().find("limited nutritional value") == -1
    assert body["diabetes_control_comment"].lower().find("sugar-free") != -1


def test_score_food_supports_openfoodfacts_product_resolution(monkeypatch) -> None:
    async def fake_fetch(self, code: str) -> OpenFoodFactsProduct | None:
        assert code == "5010123727998"
        return OpenFoodFactsProduct(
            code=code,
            product_name="Ready Salted Crisps",
            brand_name="Walkers",
            quantity="25 g packet",
            serving_size="25 g",
            serving_quantity_g=25,
            categories_tags=["en:crisps", "en:snacks"],
            labels_tags=[],
            nova_group=4,
            energy_kcal_100g=536,
            sugars_100g=0.5,
            fibre_100g=4.2,
            protein_100g=6.1,
            carbohydrates_100g=49,
            saturated_fat_100g=2.9,
            salt_100g=1.2,
        )

    monkeypatch.setattr(OpenFoodFactsClient, "fetch_product", fake_fetch)

    payload = {
        "confirmed_profile_id": "off:5010123727998",
        "confirmed_food_name": "Walkers Ready Salted Crisps",
        "portion_label": "1 packet",
        "portion_grams_estimate": 25,
        "meal_type": "snack",
        "original_input": "packet of walkers crisps",
        "confidence": 0.91,
    }
    response_one = client.post("/score/food", json=payload)
    response_two = client.post("/score/food", json=payload)
    assert response_one.status_code == 200
    assert response_one.json() == response_two.json()
    body = response_one.json()["scored_food"]
    assert body["profile_id"] == "off:5010123727998"
    assert body["factor_breakdown"]["healthy_eating_factors"]


def test_score_food_supports_gemini_grounded_resolution() -> None:
    candidate, profile = build_gemini_grounded_candidate(
        hint=GeminiFoodHint(
            label="tuna sub roll",
            aliases=["sub roll", "tuna roll"],
            confidence=0.78,
            likely_branded=True,
            likely_portion_labels=["1 roll"],
            notes=["This sounds like a prepared branded item."],
        ),
        original_input="tuna sub roll",
    )
    register_profiles([profile])

    payload = {
        "confirmed_profile_id": candidate.profile_id,
        "confirmed_food_name": candidate.display_name,
        "portion_label": "1 roll",
        "portion_grams_estimate": 180,
        "meal_type": "lunch",
        "original_input": "tuna sub roll",
        "confidence": candidate.confidence,
    }

    response_one = client.post("/score/food", json=payload)
    response_two = client.post("/score/food", json=payload)
    assert response_one.status_code == 200
    assert response_one.json() == response_two.json()
    body = response_one.json()["scored_food"]
    assert body["confirmed_food_name"].lower() == "tuna sub roll"
    assert body["factor_breakdown"]["diabetes_control_factors"]


def test_score_food_supports_gemini_official_source_resolution() -> None:
    candidate, profile = build_gemini_grounded_candidate(
        hint=GeminiFoodHint(
            label="tuna sub roll",
            aliases=["sub roll", "tuna roll"],
            confidence=0.82,
            brand_name="Tesco",
            likely_branded=True,
            likely_portion_labels=["1 pack"],
            notes=["This sounds like a branded prepared lunch item."],
        ),
        original_input="Tesco tuna sub roll",
        lookup=GeminiBrandedProductLookup(
            product_name="Tuna Sub Roll",
            brand_name="Tesco",
            pack_size="1 pack (210 g)",
            serving_size="1 pack (210 g)",
            nutrition_per_100g=ExtractedNutrition(
                energy_kcal=218,
                fat_g=8.6,
                saturates_g=1.2,
                carbohydrates_g=24,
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
        ),
    )
    register_profiles([profile])

    payload = {
        "confirmed_profile_id": candidate.profile_id,
        "confirmed_food_name": candidate.display_name,
        "portion_label": "1 pack",
        "portion_grams_estimate": 210,
        "meal_type": "lunch",
        "original_input": "Tesco tuna sub roll",
        "confidence": candidate.confidence,
        "source_type": candidate.source_type,
        "branded_vs_generic": candidate.branded_vs_generic,
        "matched_brand_name": candidate.matched_brand_name,
        "source_detail_type": candidate.source_detail_type,
        "source_url": candidate.source_url,
        "exactness": candidate.exactness,
    }

    response = client.post("/score/food", json=payload)
    assert response.status_code == 200
    body = response.json()["scored_food"]
    assert body["source_type"] == "gemini_grounded"
    assert body["source_detail_type"] == "retailer"
    assert body["source_url"] == "https://www.tesco.com/groceries/en-GB/products/123456789"
    assert body["exactness"] == "exact"


def test_acceptance_inputs_return_sensible_candidates_and_stable_scores(monkeypatch) -> None:
    async def no_lookup(
        self,
        *,
        user_text: str,
        hint: GeminiFoodHint,
    ) -> GeminiBrandedProductLookup | None:
        return None

    async def no_results(
        self,
        query: str,
        *,
        brand_name: str | None = None,
        limit: int = 4,
    ) -> list[OpenFoodFactsProduct]:
        return []

    monkeypatch.setattr(GeminiClient, "configured", property(lambda self: False))
    monkeypatch.setattr(GeminiClient, "lookup_branded_product", no_lookup)
    monkeypatch.setattr(OpenFoodFactsClient, "search_products", no_results)

    cases = [
        ("beans on toast", ["beans on toast"], "breakfast"),
        ("2 crumpets with butter", ["crumpets", "butter"], "breakfast"),
        ("large latte", ["latte", "cappuccino"], "drink"),
        ("tea with milk", ["tea with milk"], "drink"),
        ("fish and chips", ["fish and chips"], "dinner"),
        ("curry and rice", ["curry and rice"], "dinner"),
        ("jacket potato with beans", ["jacket potato with beans"], "lunch"),
        ("white toast with jam", ["white toast", "jam", "toast"], "breakfast"),
        ("chicken salad sandwich", ["chicken salad sandwich"], "lunch"),
        ("packet of crisps", ["crisps", "meal deal crisps side"], "snack"),
    ]

    for user_input, expected_labels, meal_type in cases:
        analysis = _analyse(user_input, meal_type)
        assert analysis["candidates"], user_input
        labels = [candidate["display_name"].lower() for candidate in analysis["candidates"]]
        assert any(any(expected in label for expected in expected_labels) for label in labels), user_input

        first = analysis["candidates"][0]
        scored_once = _score(first, user_input, meal_type=meal_type)
        scored_twice = _score(first, user_input, meal_type=meal_type)
        assert scored_once == scored_twice, user_input
