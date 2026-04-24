import 'dart:convert';

import 'package:drift/drift.dart' as drift;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/food_candidate.dart';
import '../../domain/entities/daily_summary.dart';
import '../../domain/entities/food_log_entry.dart';
import '../../domain/entities/scored_food_result.dart';
import '../../domain/enums/input_method.dart';
import '../../domain/enums/meal_type.dart';
import '../../domain/repositories/food_log_repository.dart';
import '../../services/daily_summary_rules.dart';
import '../local/drift/app_database.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);
  return database;
});

final foodLogRepositoryProvider = Provider<FoodLogRepository>(
  (ref) => FoodLogRepositoryImpl(ref.watch(appDatabaseProvider)),
);

class FoodLogRepositoryImpl implements FoodLogRepository {
  FoodLogRepositoryImpl(this._database);

  final AppDatabase _database;
  final DailySummaryRules _rules = DailySummaryRules();

  @override
  Stream<List<FoodLogEntryModel>> watchTodayEntries() => _database.foodLogDao.watchTodayEntries();

  @override
  Stream<DailySummaryModel> watchTodaySummary() => _database.dailySummaryDao.watchTodaySummary();

  @override
  Future<void> saveScoredEntry({
    required String originalInput,
    required MealType mealType,
    required double confidence,
    required FoodCandidate candidate,
    required ScoredFoodResult result,
  }) async {
    await _database.transaction(() async {
      await _database.into(_database.foodLogEntries).insert(
            FoodLogEntriesCompanion.insert(
              createdAt: DateTime.now(),
              mealType: mealType.value,
              inputMethod: InputMethod.text.name,
              originalUserInput: originalInput,
              confirmedFoodName: result.confirmedFoodName,
              profileId: result.profileId,
              sourceType: drift.Value(candidate.sourceType),
              brandedVsGeneric: drift.Value(candidate.brandedVsGeneric),
              matchedBrandName: drift.Value(candidate.matchedBrandName),
              sourceDetailType: drift.Value(candidate.sourceDetailType),
              sourceUrl: drift.Value(candidate.sourceUrl),
              exactness: drift.Value(candidate.exactness),
              portionLabel: result.portionLabel,
              portionGramsEstimate: result.portionGramsEstimate,
              healthyEatingScore: result.healthyEatingScore,
              diabetesControlScore: result.diabetesControlScore,
              explanation: result.explanation,
              alternativeSuggestion: drift.Value(result.alternativeSuggestion),
              confidence: confidence,
              nutritionSignalsJson: jsonEncode(result.nutritionSignals.toJson()),
              tagsJson: jsonEncode(result.tags),
              factorBreakdownJson: jsonEncode(result.factorBreakdown.toJson()),
            ),
          );

      final todayEntries = await _database.foodLogDao.watchTodayEntries().first;
      final summary = _rules.compute(DateTime.now(), todayEntries);
      await _database.into(_database.dailySummaries).insertOnConflictUpdate(
            DailySummariesCompanion.insert(
              dateKey: summary.date.toIso8601String(),
              averageHealthyEatingScore: summary.averageHealthyEatingScore,
              averageDiabetesControlScore: summary.averageDiabetesControlScore,
              totalFoodsLogged: summary.totalFoodsLogged,
              categoryRatingsJson: jsonEncode(
                summary.categoryRatings.map((item) => item.toJson()).toList(),
              ),
            ),
          );
    });
  }
}
