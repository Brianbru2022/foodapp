import '../../../domain/entities/food_analysis.dart';
import '../../../domain/entities/food_candidate.dart';
import '../../../domain/enums/meal_type.dart';

class ScoreFoodDto {
  const ScoreFoodDto({
    required this.analysis,
    required this.candidate,
    required this.portionLabel,
    required this.portionGramsEstimate,
    required this.mealType,
  });

  final FoodAnalysis analysis;
  final FoodCandidate candidate;
  final String portionLabel;
  final double portionGramsEstimate;
  final MealType mealType;

  Map<String, dynamic> toJson() => {
        'analysis_id': analysis.analysisId,
        'confirmed_profile_id': candidate.profileId,
        'confirmed_food_name': candidate.displayName,
        'portion_label': portionLabel,
        'portion_grams_estimate': portionGramsEstimate,
        'meal_type': mealType.value,
        'original_input': analysis.originalInput,
        'confidence': candidate.confidence,
        'source_type': candidate.sourceType,
        'branded_vs_generic': candidate.brandedVsGeneric,
        'matched_brand_name': candidate.matchedBrandName,
        'source_detail_type': candidate.sourceDetailType,
        'source_url': candidate.sourceUrl,
        'exactness': candidate.exactness,
      };
}
