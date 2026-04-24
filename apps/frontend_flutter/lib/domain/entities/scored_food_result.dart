import 'extracted_nutrition.dart';
import 'nutrition_signals.dart';
import 'scoring_factor_breakdown.dart';

class ScoredFoodResult {
  const ScoredFoodResult({
    required this.confirmedFoodName,
    required this.profileId,
    required this.portionLabel,
    required this.portionGramsEstimate,
    required this.healthyEatingScore,
    required this.diabetesControlScore,
    required this.factorBreakdown,
    required this.explanation,
    required this.healthyEatingComment,
    required this.diabetesControlComment,
    required this.alternativeSuggestion,
    required this.nutritionSignals,
    required this.foodContext,
    required this.nutritionPer100g,
    required this.nutritionPerServing,
    required this.nutritionServingLabel,
    required this.tags,
    required this.sourceType,
    required this.brandedVsGeneric,
    required this.matchedBrandName,
    required this.sourceDetailType,
    required this.sourceUrl,
    required this.exactness,
  });

  final String confirmedFoodName;
  final String profileId;
  final String portionLabel;
  final double portionGramsEstimate;
  final int healthyEatingScore;
  final int diabetesControlScore;
  final ScoringFactorBreakdown factorBreakdown;
  final String explanation;
  final String? healthyEatingComment;
  final String? diabetesControlComment;
  final String? alternativeSuggestion;
  final NutritionSignals nutritionSignals;
  final String? foodContext;
  final ExtractedNutrition? nutritionPer100g;
  final ExtractedNutrition? nutritionPerServing;
  final String? nutritionServingLabel;
  final List<String> tags;
  final String sourceType;
  final String brandedVsGeneric;
  final String? matchedBrandName;
  final String? sourceDetailType;
  final String? sourceUrl;
  final String? exactness;

  factory ScoredFoodResult.fromJson(Map<String, dynamic> json) =>
      ScoredFoodResult(
        confirmedFoodName: json['confirmed_food_name'] as String,
        profileId: json['profile_id'] as String,
        portionLabel: json['portion_label'] as String,
        portionGramsEstimate:
            (json['portion_grams_estimate'] as num).toDouble(),
        healthyEatingScore: json['healthy_eating_score'] as int,
        diabetesControlScore: json['diabetes_control_score'] as int,
        factorBreakdown: ScoringFactorBreakdown.fromJson(
          json['factor_breakdown'] as Map<String, dynamic>,
        ),
        explanation: json['explanation'] as String,
        healthyEatingComment: json['healthy_eating_comment'] as String?,
        diabetesControlComment: json['diabetes_control_comment'] as String?,
        alternativeSuggestion: json['alternative_suggestion'] as String?,
        nutritionSignals: NutritionSignals.fromJson(
          json['nutrition_signals'] as Map<String, dynamic>,
        ),
        foodContext: json['food_context'] as String?,
        nutritionPer100g: json['nutrition_per_100g'] == null
            ? null
            : ExtractedNutrition.fromJson(
                json['nutrition_per_100g'] as Map<String, dynamic>,
              ),
        nutritionPerServing: json['nutrition_per_serving'] == null
            ? null
            : ExtractedNutrition.fromJson(
                json['nutrition_per_serving'] as Map<String, dynamic>,
              ),
        nutritionServingLabel: json['nutrition_serving_label'] as String?,
        tags: (json['tags'] as List<dynamic>).cast<String>(),
        sourceType: json['source_type'] as String? ?? 'internal_profile',
        brandedVsGeneric: json['branded_vs_generic'] as String? ?? 'generic',
        matchedBrandName: json['matched_brand_name'] as String?,
        sourceDetailType: json['source_detail_type'] as String?,
        sourceUrl: json['source_url'] as String?,
        exactness: json['exactness'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'confirmed_food_name': confirmedFoodName,
        'profile_id': profileId,
        'portion_label': portionLabel,
        'portion_grams_estimate': portionGramsEstimate,
        'healthy_eating_score': healthyEatingScore,
        'diabetes_control_score': diabetesControlScore,
        'factor_breakdown': factorBreakdown.toJson(),
        'explanation': explanation,
        'healthy_eating_comment': healthyEatingComment,
        'diabetes_control_comment': diabetesControlComment,
        'alternative_suggestion': alternativeSuggestion,
        'nutrition_signals': nutritionSignals.toJson(),
        'food_context': foodContext,
        'nutrition_per_100g': nutritionPer100g?.toJson(),
        'nutrition_per_serving': nutritionPerServing?.toJson(),
        'nutrition_serving_label': nutritionServingLabel,
        'tags': tags,
        'source_type': sourceType,
        'branded_vs_generic': brandedVsGeneric,
        'matched_brand_name': matchedBrandName,
        'source_detail_type': sourceDetailType,
        'source_url': sourceUrl,
        'exactness': exactness,
      };
}
