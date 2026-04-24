import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/repositories/food_analysis_repository_impl.dart';
import '../../../data/repositories/food_log_repository_impl.dart';
import '../../../domain/entities/food_analysis.dart';
import '../../../domain/entities/food_candidate.dart';
import '../../../domain/entities/scored_food_result.dart';
import '../../../domain/enums/meal_type.dart';
import '../../../domain/repositories/food_analysis_repository.dart';
import '../../../domain/repositories/food_log_repository.dart';

final confirmFoodControllerProvider =
    StateNotifierProvider<ConfirmFoodController, AsyncValue<void>>(
  (ref) => ConfirmFoodController(
    analysisRepository: ref.watch(foodAnalysisRepositoryProvider),
    logRepository: ref.watch(foodLogRepositoryProvider),
  ),
);

class ConfirmFoodController extends StateNotifier<AsyncValue<void>> {
  ConfirmFoodController({
    required this.analysisRepository,
    required this.logRepository,
  }) : super(const AsyncData(null));

  final FoodAnalysisRepository analysisRepository;
  final FoodLogRepository logRepository;

  Future<ScoredFoodResult> scoreAndSave({
    required FoodAnalysis analysis,
    required FoodCandidate candidate,
    required String portionLabel,
    required double portionGramsEstimate,
    required MealType mealType,
  }) async {
    state = const AsyncLoading();
    final result = await analysisRepository.scoreFood(
      analysis: analysis,
      candidate: candidate,
      portionLabel: portionLabel,
      portionGramsEstimate: portionGramsEstimate,
      mealType: mealType,
    );
    await logRepository.saveScoredEntry(
      originalInput: analysis.originalInput,
      mealType: mealType,
      confidence: candidate.confidence,
      candidate: candidate,
      result: result,
    );
    state = const AsyncData(null);
    return result;
  }
}
