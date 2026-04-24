import '../entities/daily_summary.dart';
import '../entities/food_candidate.dart';
import '../entities/food_log_entry.dart';
import '../entities/scored_food_result.dart';
import '../enums/meal_type.dart';

abstract class FoodLogRepository {
  Stream<List<FoodLogEntryModel>> watchTodayEntries();
  Future<void> saveScoredEntry({
    required String originalInput,
    required MealType mealType,
    required double confidence,
    required FoodCandidate candidate,
    required ScoredFoodResult result,
  });

  Stream<DailySummaryModel> watchTodaySummary();
}
