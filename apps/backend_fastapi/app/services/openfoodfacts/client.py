import re
from difflib import SequenceMatcher

import httpx

from app.core.settings import get_settings
from app.schemas.analyze import ExtractedNutrition, FoodCandidate, GeminiFoodHint
from app.schemas.common import (
    BrandedSourceType,
    BrandedVsGeneric,
    MatchExactness,
    NutritionSignals,
    PortionOption,
    SourceType,
)
from app.schemas.food_profiles import ResolvedFoodProfile
from app.schemas.openfoodfacts import OpenFoodFactsProduct
from app.services.food_resolution.alias_normalizer import normalise_text, tokenize
from app.services.explanations.food_context import classify_food_context


class OpenFoodFactsClient:
    def __init__(self) -> None:
        self.settings = get_settings()

    async def search_products(
        self,
        query: str,
        *,
        brand_name: str | None = None,
        limit: int = 4,
    ) -> list[OpenFoodFactsProduct]:
        params = {
            "search_terms": query if not brand_name else f"{brand_name} {query}",
            "search_simple": 1,
            "action": "process",
            "json": 1,
            "page_size": limit,
            "fields": ",".join(
                [
                    "code",
                    "product_name",
                    "brands",
                    "quantity",
                    "serving_size",
                    "serving_quantity",
                    "packaging",
                    "categories_tags",
                    "labels_tags",
                    "nova_group",
                    "image_front_small_url",
                    "nutriments",
                ]
            ),
        }
        async with httpx.AsyncClient(timeout=self.settings.request_timeout_seconds) as client:
            response = await client.get(
                "https://world.openfoodfacts.org/cgi/search.pl",
                params=params,
            )
            response.raise_for_status()
            payload = response.json()
        return [
            product
            for raw_product in payload.get("products", [])
            if (product := self._parse_product(raw_product)) is not None
        ]

    async def fetch_product(self, code: str) -> OpenFoodFactsProduct | None:
        async with httpx.AsyncClient(timeout=self.settings.request_timeout_seconds) as client:
            response = await client.get(
                f"https://world.openfoodfacts.org/api/v2/product/{code}.json",
                params={
                    "fields": ",".join(
                        [
                            "code",
                            "product_name",
                            "brands",
                            "quantity",
                            "serving_size",
                            "serving_quantity",
                            "packaging",
                            "categories_tags",
                            "labels_tags",
                            "nova_group",
                            "image_front_small_url",
                            "nutriments",
                        ]
                    )
                },
            )
            response.raise_for_status()
            payload = response.json()
        return self._parse_product(payload.get("product"))

    def _parse_product(self, raw_product: dict | None) -> OpenFoodFactsProduct | None:
        if not raw_product:
            return None
        code = str(raw_product.get("code") or "").strip()
        product_name = str(
            raw_product.get("product_name")
            or raw_product.get("product_name_en")
            or raw_product.get("generic_name")
            or ""
        ).strip()
        if not code or not product_name:
            return None

        nutriments = raw_product.get("nutriments") or {}
        brand_name = _first_brand_name(raw_product.get("brands"))
        product = OpenFoodFactsProduct.model_validate(
            {
                "code": code,
                "product_name": product_name,
                "brand_name": brand_name,
                "quantity": raw_product.get("quantity"),
                "serving_size": raw_product.get("serving_size"),
                "serving_quantity_g": _to_float(raw_product.get("serving_quantity")),
                "packaging": raw_product.get("packaging"),
                "categories_tags": raw_product.get("categories_tags") or [],
                "labels_tags": raw_product.get("labels_tags") or [],
                "nova_group": raw_product.get("nova_group"),
                "image_url": raw_product.get("image_front_small_url"),
                "energy_kcal_100g": _to_float(
                    nutriments.get("energy-kcal_100g")
                    or nutriments.get("energy-kcal")
                ),
                "sugars_100g": _to_float(nutriments.get("sugars_100g")),
                "fibre_100g": _to_float(
                    nutriments.get("fiber_100g") or nutriments.get("fibre_100g")
                ),
                "protein_100g": _to_float(nutriments.get("proteins_100g")),
                "carbohydrates_100g": _to_float(nutriments.get("carbohydrates_100g")),
                "saturated_fat_100g": _to_float(
                    nutriments.get("saturated-fat_100g")
                ),
                "salt_100g": _to_float(nutriments.get("salt_100g")),
            }
        )
        if not any(
            value is not None
            for value in [
                product.energy_kcal_100g,
                product.sugars_100g,
                product.fibre_100g,
                product.protein_100g,
                product.carbohydrates_100g,
            ]
        ):
            return None
        return product


def openfoodfacts_candidate_from_product(
    *,
    product: OpenFoodFactsProduct,
    hint: GeminiFoodHint,
    original_input: str,
) -> FoodCandidate | None:
    score = _score_product_match(product, hint, original_input)
    if score < 0.42:
        return None

    reasons = [f"Matched branded packaging to '{product.display_name}'."]
    if product.brand_name:
        reasons.append(f"Brand match: {product.brand_name}.")
    if hint.notes:
        reasons.extend(hint.notes[:1])

    return FoodCandidate(
        candidate_id=f"off:{product.code}:{abs(hash(product.display_name))}",
        profile_id=f"off:{product.code}",
        display_name=product.display_name,
        matched_alias=product.product_name,
        source_type=SourceType.OPENFOODFACTS,
        branded_vs_generic=BrandedVsGeneric.BRANDED,
        matched_brand_name=product.brand_name,
        confidence=min(0.99, round((score * 0.72) + (hint.confidence * 0.28), 3)),
        requires_confirmation=True,
        portion_options=_build_portion_options(product),
        source_detail_type=BrandedSourceType.OTHER,
        source_url=f"https://world.openfoodfacts.org/product/{product.code}",
        exactness=_openfoodfacts_exactness(score, product, hint, original_input),
        match_reasons=reasons,
    )


def openfoodfacts_product_to_profile(product: OpenFoodFactsProduct) -> ResolvedFoodProfile:
    signals = _nutrition_signals_from_product(product)
    swap_suggestions = _swap_suggestions_for_product(product, signals)
    tags = _tags_for_product(product)
    profile = ResolvedFoodProfile(
        profile_id=f"off:{product.code}",
        canonical_name=normalise_text(product.display_name),
        display_name=product.display_name,
        uk_food_aliases=[alias for alias in [product.product_name, product.brand_name] if alias],
        category=tags[0] if tags else "packaged_food",
        source_type=SourceType.OPENFOODFACTS,
        branded_vs_generic=BrandedVsGeneric.BRANDED,
        matched_brand_name=product.brand_name,
        source_detail_type=BrandedSourceType.OTHER,
        source_url=f"https://world.openfoodfacts.org/product/{product.code}",
        exactness=MatchExactness.EXACT,
        food_context=None,
        nutrition_per_100g=ExtractedNutrition(
            energy_kcal=product.energy_kcal_100g,
            saturates_g=product.saturated_fat_100g,
            carbohydrates_g=product.carbohydrates_100g,
            sugars_g=product.sugars_100g,
            fibre_g=product.fibre_100g,
            protein_g=product.protein_100g,
            salt_g=product.salt_100g,
        ),
        nutrition_per_serving=ExtractedNutrition(
            energy_kcal=((product.energy_kcal_100g or 0) * ((product.serving_quantity_g or 0) / 100))
            if product.serving_quantity_g and product.energy_kcal_100g is not None
            else None,
            saturates_g=((product.saturated_fat_100g or 0) * ((product.serving_quantity_g or 0) / 100))
            if product.serving_quantity_g and product.saturated_fat_100g is not None
            else None,
            carbohydrates_g=((product.carbohydrates_100g or 0) * ((product.serving_quantity_g or 0) / 100))
            if product.serving_quantity_g and product.carbohydrates_100g is not None
            else None,
            sugars_g=((product.sugars_100g or 0) * ((product.serving_quantity_g or 0) / 100))
            if product.serving_quantity_g and product.sugars_100g is not None
            else None,
            fibre_g=((product.fibre_100g or 0) * ((product.serving_quantity_g or 0) / 100))
            if product.serving_quantity_g and product.fibre_100g is not None
            else None,
            protein_g=((product.protein_100g or 0) * ((product.serving_quantity_g or 0) / 100))
            if product.serving_quantity_g and product.protein_100g is not None
            else None,
            salt_g=((product.salt_100g or 0) * ((product.serving_quantity_g or 0) / 100))
            if product.serving_quantity_g and product.salt_100g is not None
            else None,
        )
        if product.serving_quantity_g
        else None,
        nutrition_serving_label=product.serving_size or product.quantity,
        default_uk_portions=_build_portion_options(product),
        nutrition_signals=signals,
        swap_suggestions=swap_suggestions,
        tags=tags,
    )
    return profile.model_copy(update={"food_context": classify_food_context(profile)})


def is_exact_openfoodfacts_match(
    *,
    product: OpenFoodFactsProduct,
    hint: GeminiFoodHint,
    original_input: str,
) -> bool:
    exactness = _openfoodfacts_exactness(
        _score_product_match(product, hint, original_input),
        product,
        hint,
        original_input,
    )
    return exactness == MatchExactness.EXACT


def _score_product_match(
    product: OpenFoodFactsProduct,
    hint: GeminiFoodHint,
    original_input: str,
) -> float:
    query_text = " ".join([hint.label, *hint.aliases, original_input]).strip()
    query_normalized = normalise_text(query_text)
    product_strings = [
        product.product_name,
        product.display_name,
        product.brand_name or "",
        " ".join(product.categories_tags),
    ]
    product_normalized = normalise_text(" ".join(product_strings))
    fuzzy = SequenceMatcher(None, query_normalized, product_normalized).ratio()

    query_tokens = set(tokenize(query_text))
    product_tokens = set(tokenize(" ".join(product_strings)))
    overlap = len(query_tokens & product_tokens) / max(1, len(query_tokens))

    brand_bonus = 0.0
    if product.brand_name:
        product_brand = normalise_text(product.brand_name)
        if hint.brand_name and product_brand == normalise_text(hint.brand_name):
            brand_bonus = 0.25
        elif product_brand in query_normalized:
            brand_bonus = 0.2

    packaged_bonus = 0.08 if hint.likely_branded else 0.0
    display_bonus = 0.0
    display_name_normalized = normalise_text(product.display_name)
    original_normalized = normalise_text(original_input)
    if display_name_normalized in original_normalized or original_normalized in display_name_normalized:
        display_bonus = 0.24

    return min(
        1.0,
        round(
            (fuzzy * 0.5) + (overlap * 0.22) + brand_bonus + packaged_bonus + display_bonus,
            3,
        ),
    )


def _openfoodfacts_exactness(
    score: float,
    product: OpenFoodFactsProduct,
    hint: GeminiFoodHint,
    original_input: str,
) -> MatchExactness:
    normalized_query = normalise_text(" ".join([hint.label, *hint.aliases, original_input]))
    normalized_name = normalise_text(product.display_name)
    normalized_brand = normalise_text(product.brand_name or "")
    if score >= 0.74 and (
        normalized_name in normalized_query
        or normalized_query in normalized_name
        or (normalized_brand and normalized_brand in normalized_query)
    ):
        return MatchExactness.EXACT
    if score >= 0.56:
        return MatchExactness.LIKELY_VARIANT
    return MatchExactness.GENERIC_FALLBACK


def _build_portion_options(product: OpenFoodFactsProduct) -> list[PortionOption]:
    options: list[PortionOption] = []
    seen: set[tuple[str, int]] = set()

    def add_option(label: str, grams_estimate: float, *, is_default: bool = False) -> None:
        key = (label, int(round(grams_estimate)))
        if grams_estimate <= 0 or key in seen:
            return
        seen.add(key)
        options.append(
            PortionOption(
                label=label,
                grams_estimate=round(grams_estimate, 1),
                is_default=is_default,
            )
        )

    if product.serving_quantity_g:
        add_option("1 serving", product.serving_quantity_g, is_default=True)
    elif product.serving_size:
        serving_qty = _extract_quantity(product.serving_size)
        if serving_qty:
            add_option("1 serving", serving_qty, is_default=True)

    if product.quantity:
        pack_qty = _extract_quantity(product.quantity)
        if pack_qty:
            add_option(_container_label(product), pack_qty, is_default=not options)

    add_option("100 g", 100, is_default=not options)
    return options[:3] or [PortionOption(label="1 serving", grams_estimate=100, is_default=True)]


def _nutrition_signals_from_product(product: OpenFoodFactsProduct) -> NutritionSignals:
    text = normalise_text(
        " ".join(
            [
                product.display_name,
                product.quantity or "",
                product.serving_size or "",
                " ".join(product.categories_tags),
                " ".join(product.labels_tags),
            ]
        )
    )
    fibre = product.fibre_100g or 0.0
    protein = product.protein_100g or 0.0
    sugars = product.sugars_100g or 0.0
    carbs = product.carbohydrates_100g or 0.0
    sat_fat = product.saturated_fat_100g or 0.0
    kcal = product.energy_kcal_100g or 0.0
    serving_g = product.serving_quantity_g or _extract_quantity(product.quantity or "") or 100.0
    serving_kcal = (kcal * serving_g) / 100 if kcal else 0.0

    is_drink = any(word in text for word in ["drink", "cola", "juice", "soda", "beverage"]) or "ml" in text
    has_wholegrain = any(word in text for word in ["wholegrain", "wholemeal", "seeded", "oat", "oats"])
    has_legumes = any(word in text for word in ["bean", "beans", "lentil", "chickpea", "pulse"])
    has_vegetables = any(word in text for word in ["vegetable", "salad", "pea", "tomato", "spinach", "broccoli"])
    has_fruit = any(word in text for word in ["fruit", "apple", "banana", "berry", "orange"])

    fibre_level = 3 if fibre >= 6 else 2 if fibre >= 3 else 1 if fibre >= 1.5 else 0
    protein_level = 3 if protein >= 15 else 2 if protein >= 8 else 1 if protein >= 3 else 0
    added_sugar_level = (
        3
        if (is_drink and sugars >= 5) or sugars >= 22.5
        else 2
        if sugars >= 10
        else 1
        if sugars >= 5
        else 0
    )
    liquid_sugar = is_drink and sugars >= 5 and "diet" not in text and "zero" not in text and "no-added-sugar" not in text
    carb_quality = (
        3
        if has_wholegrain or fibre >= 6 or has_legumes
        else 2
        if fibre >= 3 or has_fruit or has_vegetables
        else 0
        if carbs >= 15 and sugars >= 10 and fibre < 2
        else 1
    )
    glycaemic_impact = (
        0
        if has_legumes or (fibre >= 6 and sugars < 5)
        else 1
        if has_wholegrain or fibre >= 3 or protein >= 8
        else 3
        if liquid_sugar or (carbs >= 20 and fibre < 2 and sugars >= 10)
        else 2
    )
    processing_level = (
        3
        if product.nova_group == 4
        else 2
        if product.nova_group == 3
        else 1
        if product.nova_group == 2
        else 0
    )
    saturated_fat_level = 3 if sat_fat >= 5 else 2 if sat_fat >= 2 else 1 if sat_fat >= 1 else 0
    vegetable_presence = 3 if has_vegetables and fibre >= 4 else 2 if has_vegetables else 0
    wholegrain_presence = 3 if has_wholegrain and fibre >= 6 else 2 if has_wholegrain else 0
    legume_presence = 3 if has_legumes else 0
    fruit_presence = 3 if has_fruit else 0
    portion_energy_density = 3 if serving_kcal >= 300 or kcal >= 300 else 2 if serving_kcal >= 180 or kcal >= 180 else 1 if serving_kcal >= 90 or kcal >= 90 else 0
    meal_balance_support = (
        3
        if protein_level >= 2 and (vegetable_presence >= 2 or legume_presence >= 2 or fibre_level >= 2)
        else 2
        if protein_level >= 2 or fibre_level >= 2
        else 0
        if liquid_sugar
        else 1
    )

    return NutritionSignals(
        fibre_level=fibre_level,
        protein_level=protein_level,
        carb_quality=carb_quality,
        glycaemic_impact=glycaemic_impact,
        added_sugar_level=added_sugar_level,
        liquid_sugar=liquid_sugar,
        processing_level=processing_level,
        saturated_fat_level=saturated_fat_level,
        vegetable_presence=vegetable_presence,
        wholegrain_presence=wholegrain_presence,
        legume_presence=legume_presence,
        fruit_presence=fruit_presence,
        portion_energy_density=portion_energy_density,
        meal_balance_support=meal_balance_support,
    )


def _swap_suggestions_for_product(
    product: OpenFoodFactsProduct,
    signals: NutritionSignals,
) -> list[str]:
    text = normalise_text(product.display_name)
    if signals.liquid_sugar:
        return ["Try water, a diet fizzy drink, or no-added-sugar squash next time."]
    if "crisps" in text or "potato-chips" in " ".join(product.categories_tags):
        return ["Try a smaller pack, fruit, or plain yoghurt next time."]
    if "biscuit" in text or "cookies" in " ".join(product.categories_tags):
        return ["Try oatcakes, fruit, or yoghurt next time."]
    if "cereal" in text and signals.fibre_level < 2:
        return ["Try a higher-fibre cereal such as porridge or Weetabix next time."]
    if signals.carb_quality <= 1 and "bread" in text:
        return ["Try a wholegrain version next time if one is available."]
    return []


def _tags_for_product(product: OpenFoodFactsProduct) -> list[str]:
    text = normalise_text(" ".join([product.display_name, " ".join(product.categories_tags)]))
    tags: list[str] = ["packaged_food"]
    if any(word in text for word in ["drink", "cola", "juice", "beverage"]):
        tags.append("drink")
    if any(word in text for word in ["crisps", "chips", "snack"]):
        tags.append("snack")
    if "biscuit" in text:
        tags.append("biscuits")
    if any(word in text for word in ["cereal", "porridge", "weetabix", "cornflakes"]):
        tags.append("breakfast")
    return list(dict.fromkeys(tags))


def _first_brand_name(value: str | None) -> str | None:
    if not value:
        return None
    return value.split(",")[0].strip() or None


def _to_float(value: object) -> float | None:
    try:
        if value is None or value == "":
            return None
        return float(value)
    except (TypeError, ValueError):
        return None


def _extract_quantity(text: str) -> float | None:
    match = re.search(r"(\d+(?:[.,]\d+)?)\s*(g|ml)", text.lower())
    if not match:
        return None
    return float(match.group(1).replace(",", "."))


def _container_label(product: OpenFoodFactsProduct) -> str:
    text = normalise_text(" ".join(filter(None, [product.quantity, product.packaging, product.product_name])))
    if "can" in text:
        return "1 can"
    if "bottle" in text:
        return "1 bottle"
    if "carton" in text:
        return "1 carton"
    if "pot" in text:
        return "1 pot"
    if "packet" in text or "pack" in text or "bag" in text:
        return "1 packet"
    if "bar" in text:
        return "1 bar"
    return "1 pack"
