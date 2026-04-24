import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/network/dio_provider.dart';
import '../../domain/entities/food_analysis.dart';
import '../../domain/entities/food_candidate.dart';
import '../../domain/entities/scored_food_result.dart';
import '../../domain/enums/meal_type.dart';
import '../../domain/repositories/food_analysis_repository.dart';
import '../remote/dtos/analyze_text_food_dto.dart';
import '../remote/dtos/score_food_dto.dart';
import '../remote/food_api_client.dart';

final foodApiClientProvider = Provider<FoodApiClient>(
  (ref) => FoodApiClient(ref.watch(dioProvider)),
);

final foodAnalysisRepositoryProvider = Provider<FoodAnalysisRepository>(
  (ref) => FoodAnalysisRepositoryImpl(ref.watch(foodApiClientProvider)),
);

class FoodAnalysisRepositoryImpl implements FoodAnalysisRepository {
  FoodAnalysisRepositoryImpl(this._client);

  final FoodApiClient _client;

  @override
  Future<FoodAnalysis> analyzeTextFood({
    required String text,
    required MealType mealType,
  }) {
    return _client.analyzeTextFood(
      AnalyzeTextFoodDto(text: text, mealType: mealType),
    );
  }

  @override
  Future<ScoredFoodResult> scoreFood({
    required FoodAnalysis analysis,
    required FoodCandidate candidate,
    required String portionLabel,
    required double portionGramsEstimate,
    required MealType mealType,
  }) {
    return _client.scoreFood(
      ScoreFoodDto(
        analysis: analysis,
        candidate: candidate,
        portionLabel: portionLabel,
        portionGramsEstimate: portionGramsEstimate,
        mealType: mealType,
      ),
    );
  }
}
