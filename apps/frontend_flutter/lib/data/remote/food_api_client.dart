import 'package:dio/dio.dart';

import '../../domain/entities/food_analysis.dart';
import '../../domain/entities/scored_food_result.dart';
import 'dtos/analyze_text_food_dto.dart';
import 'dtos/score_food_dto.dart';

class FoodApiClient {
  const FoodApiClient(this._dio);

  final Dio _dio;

  Future<FoodAnalysis> analyzeTextFood(AnalyzeTextFoodDto dto) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '/analyze/text-food',
      data: dto.toJson(),
    );
    return FoodAnalysis.fromJson(response.data!);
  }

  Future<ScoredFoodResult> scoreFood(ScoreFoodDto dto) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '/score/food',
      data: dto.toJson(),
    );
    return ScoredFoodResult.fromJson(response.data!['scored_food'] as Map<String, dynamic>);
  }
}
