import '../entities/food_analysis.dart';
import '../entities/food_candidate.dart';
import '../entities/scored_food_result.dart';
import '../enums/meal_type.dart';

abstract class FoodAnalysisRepository {
  Future<FoodAnalysis> analyzeTextFood({
    required String text,
    required MealType mealType,
  });

  Future<ScoredFoodResult> scoreFood({
    required FoodAnalysis analysis,
    required FoodCandidate candidate,
    required String portionLabel,
    required double portionGramsEstimate,
    required MealType mealType,
  });
}
