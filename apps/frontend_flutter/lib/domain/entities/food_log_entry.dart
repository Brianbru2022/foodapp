import '../enums/input_method.dart';
import '../enums/meal_type.dart';
import 'nutrition_signals.dart';
import 'scoring_factor_breakdown.dart';

class FoodLogEntryModel {
  const FoodLogEntryModel({
    required this.id,
    required this.createdAt,
    required this.mealType,
    required this.inputMethod,
    required this.originalUserInput,
    required this.confirmedFoodName,
    required this.profileId,
    required this.sourceType,
    required this.brandedVsGeneric,
    required this.matchedBrandName,
    required this.sourceDetailType,
    required this.sourceUrl,
    required this.exactness,
    required this.portionLabel,
    required this.portionGramsEstimate,
    required this.healthyEatingScore,
    required this.diabetesControlScore,
    required this.explanation,
    required this.alternativeSuggestion,
    required this.confidence,
    required this.nutritionSignals,
    required this.tags,
    required this.factorBreakdown,
  });

  final int id;
  final DateTime createdAt;
  final MealType mealType;
  final InputMethod inputMethod;
  final String originalUserInput;
  final String confirmedFoodName;
  final String profileId;
  final String sourceType;
  final String brandedVsGeneric;
  final String? matchedBrandName;
  final String? sourceDetailType;
  final String? sourceUrl;
  final String? exactness;
  final String portionLabel;
  final double portionGramsEstimate;
  final int healthyEatingScore;
  final int diabetesControlScore;
  final String explanation;
  final String? alternativeSuggestion;
  final double confidence;
  final NutritionSignals nutritionSignals;
  final List<String> tags;
  final ScoringFactorBreakdown factorBreakdown;

  bool get isBranded => brandedVsGeneric == 'branded';
  bool get isFallbackInternal =>
      sourceType == 'internal_profile' && confidence < 0.6;
}
