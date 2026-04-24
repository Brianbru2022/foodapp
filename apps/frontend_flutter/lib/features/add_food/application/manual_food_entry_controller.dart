import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/repositories/food_analysis_repository_impl.dart';
import '../../../domain/entities/food_analysis.dart';
import '../../../domain/enums/meal_type.dart';
import '../../../domain/repositories/food_analysis_repository.dart';

final manualFoodEntryControllerProvider =
    StateNotifierProvider<ManualFoodEntryController, AsyncValue<void>>(
  (ref) => ManualFoodEntryController(ref.watch(foodAnalysisRepositoryProvider)),
);

class ManualFoodEntryController extends StateNotifier<AsyncValue<void>> {
  ManualFoodEntryController(this._repository) : super(const AsyncData(null));

  final FoodAnalysisRepository _repository;

  Future<FoodAnalysis> analyze({
    required String text,
    required MealType mealType,
  }) async {
    state = const AsyncLoading();
    final result = await AsyncValue.guard(
      () => _repository.analyzeTextFood(text: text, mealType: mealType),
    );
    state = const AsyncData(null);
    return result.requireValue;
  }
}
