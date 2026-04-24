import 'package:flutter_test/flutter_test.dart';

import 'package:frontend_flutter/services/daily_summary_rules.dart';
import 'package:frontend_flutter/domain/entities/food_log_entry.dart';
import 'package:frontend_flutter/domain/entities/nutrition_signals.dart';
import 'package:frontend_flutter/domain/entities/scoring_factor_breakdown.dart';
import 'package:frontend_flutter/domain/enums/input_method.dart';
import 'package:frontend_flutter/domain/enums/meal_type.dart';

void main() {
  test('daily summary rules build all seven categories', () {
    final entry = FoodLogEntryModel(
      id: 1,
      createdAt: DateTime(2026, 4, 15, 9),
      mealType: MealType.breakfast,
      inputMethod: InputMethod.text,
      originalUserInput: 'porridge',
      confirmedFoodName: 'Porridge',
      profileId: 'porridge',
      sourceType: 'internal_profile',
      brandedVsGeneric: 'generic',
      matchedBrandName: null,
      sourceDetailType: null,
      sourceUrl: null,
      exactness: null,
      portionLabel: '1 bowl',
      portionGramsEstimate: 250,
      healthyEatingScore: 78,
      diabetesControlScore: 74,
      explanation: 'test',
      alternativeSuggestion: null,
      confidence: 0.9,
      nutritionSignals: const NutritionSignals(
        fibreLevel: 3,
        proteinLevel: 1,
        carbQuality: 3,
        glycaemicImpact: 1,
        addedSugarLevel: 0,
        liquidSugar: false,
        processingLevel: 0,
        saturatedFatLevel: 0,
        vegetablePresence: 0,
        wholegrainPresence: 3,
        legumePresence: 0,
        fruitPresence: 0,
        portionEnergyDensity: 1,
        mealBalanceSupport: 2,
      ),
      tags: const ['breakfast', 'wholegrain'],
      factorBreakdown: const ScoringFactorBreakdown(
        healthyEatingFactors: [],
        diabetesControlFactors: [],
      ),
    );

    final summary = DailySummaryRules().compute(DateTime(2026, 4, 15), [entry]);
    expect(summary.categoryRatings, hasLength(7));
  });
}
