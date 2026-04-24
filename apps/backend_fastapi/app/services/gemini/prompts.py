def text_food_prompt(user_text: str, meal_type: str | None) -> str:
    meal_hint = meal_type or "unknown"
    return f"""
You are a UK food interpretation assistant for a healthy eating tracker.
Return strict JSON only with this exact shape:
{{
  "normalized_text": "string",
  "likely_foods": [
    {{
      "label": "string",
      "aliases": ["string"],
      "confidence": 0.0,
      "brand_name": "string or null",
      "likely_branded": false,
      "likely_portion_labels": ["string"],
      "notes": ["string"]
    }}
  ],
  "uncertainty_notes": ["string"],
  "clarifying_question": "string or null"
}}

Rules:
- UK English only.
- Prefer likely complete foods or meals, not nutrients.
- Suggest 1 to 5 likely foods.
- Use "brand_name" and "likely_branded" when the wording suggests a packaged branded product.
- For branded-looking queries, preserve the visible retailer or brand words in the label and in "brand_name" when possible.
- Do not rewrite branded or retailer-specific foods into generic meals if a branded product is plausible.
- Portion labels should be UK-friendly like "1 slice", "2 slices", "1 bowl", "1 mug", "small", "medium", "large".
- If uncertain, include short uncertainty notes and a concise clarifying question.
- Do not return calories, grams of sugar, scores, or any made-up nutrition numbers.
- Do not include markdown, prose, or code fences.

User text: {user_text}
Meal type: {meal_hint}
""".strip()


def branded_product_lookup_prompt(
    user_text: str,
    label: str,
    brand_name: str | None,
) -> str:
    brand_hint = brand_name or "unknown"
    return f"""
You are a UK branded food product lookup assistant.
Use web search to find the most credible product source for this branded food.
Prioritise:
1. official supplier or manufacturer page
2. official retailer page
3. any product page that visibly shows nutrition information

Return strict JSON only with this exact shape:
{{
  "product_name": "string",
  "brand_name": "string or null",
  "pack_size": "string or null",
  "serving_size": "string or null",
  "nutrition_per_100g": {{
    "energy_kcal": 0.0,
    "fat_g": 0.0,
    "saturates_g": 0.0,
    "carbohydrates_g": 0.0,
    "sugars_g": 0.0,
    "fibre_g": 0.0,
    "protein_g": 0.0,
    "salt_g": 0.0
  }} or null,
  "nutrition_per_pack_or_serving": {{
    "energy_kcal": 0.0,
    "fat_g": 0.0,
    "saturates_g": 0.0,
    "carbohydrates_g": 0.0,
    "sugars_g": 0.0,
    "fibre_g": 0.0,
    "protein_g": 0.0,
    "salt_g": 0.0
  }} or null,
  "source_url": "https://...",
  "source_type": "supplier | manufacturer | retailer | other",
  "exactness": "exact | likely_variant | generic_fallback",
  "confidence": 0.0,
  "requires_confirmation": true,
  "notes": ["string"]
}}

Rules:
- UK English only.
- Use only one best candidate.
- Prefer exact product matches. If only a close product variant is found, set exactness to "likely_variant".
- Use "generic_fallback" only when you cannot verify a real product listing and are falling back to the product description.
- Include source_url whenever a web source is used.
- Prioritise official retailer, supplier, and manufacturer product pages over third-party pages.
- If the query contains a retailer or supplier name, try to keep that retailer or supplier in the returned brand or product identity.
- Never invent nutrition facts. If the source does not show a value, leave it null.
- Do not return calories, sugar, or nutrition outside the JSON schema.
- Do not include markdown, prose, or code fences.

User text: {user_text}
Likely product label: {label}
Likely brand: {brand_hint}
""".strip()


def scoring_assessment_prompt(
    *,
    confirmed_food_name: str,
    original_input: str,
    meal_type: str | None,
    source_type: str,
    branded_vs_generic: str,
    matched_brand_name: str | None,
    current_context: str | None,
    current_signals: dict,
    nutrition_per_100g: dict | None,
    nutrition_per_serving: dict | None,
    nutrition_serving_label: str | None,
    tags: list[str],
) -> str:
    meal_hint = meal_type or "unknown"
    brand_hint = matched_brand_name or "unknown"
    serving_hint = nutrition_serving_label or "unknown"
    return f"""
You are a UK food scoring assessment assistant for a healthy eating and diabetes-support tracker.
Your job is NOT to give final scores. Your job is to classify the food more accurately for scoring.

Return strict JSON only with this exact shape:
{{
  "food_context": "water | diet soft drink | sugary soft drink | tea/coffee | milk-based drink | fruit juice | whole fruit | yoghurt | crisps/snack food | sandwich | mixed meal | dessert/sweet treat | condiment",
  "nutrition_signals": {{
    "fibre_level": 0,
    "protein_level": 0,
    "carb_quality": 0,
    "glycaemic_impact": 0,
    "added_sugar_level": 0,
    "liquid_sugar": false,
    "processing_level": 0,
    "saturated_fat_level": 0,
    "vegetable_presence": 0,
    "wholegrain_presence": 0,
    "legume_presence": 0,
    "fruit_presence": 0,
    "portion_energy_density": 0,
    "meal_balance_support": 0
  }},
  "confidence": 0.0,
  "assessment_notes": ["string"]
}}

Rules:
- UK English only.
- Do not return final scores.
- Do not invent exact nutrition facts beyond what is provided.
- Use the provided nutrition data when available.
- If the item is a sugar-free soft drink, prefer a drink context and do not judge it like a meal.
- If the item is a sugary drink, reflect liquid sugar and higher glycaemic impact.
- For water, focus on hydration and zero sugar/carbohydrate load.
- For tea or coffee, treat extras as relevant only when supported by the provided data or name.
- Keep assessment_notes short and factual.
- Do not include markdown, prose, or code fences.

Confirmed food name: {confirmed_food_name}
Original input: {original_input}
Meal type: {meal_hint}
Source type: {source_type}
Branded vs generic: {branded_vs_generic}
Brand: {brand_hint}
Current inferred context: {current_context or "unknown"}
Current inferred signals: {current_signals}
Nutrition per 100g/ml: {nutrition_per_100g}
Nutrition per serving: {nutrition_per_serving}
Serving label: {serving_hint}
Tags: {tags}
""".strip()
