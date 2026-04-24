import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../../domain/entities/daily_category_rating.dart';
import '../../../domain/entities/daily_summary.dart' as domain;
import '../../../domain/entities/food_log_entry.dart' as domain;
import '../../../domain/entities/nutrition_signals.dart';
import '../../../domain/entities/scoring_factor_breakdown.dart';
import '../../../domain/enums/input_method.dart';
import '../../../domain/enums/meal_type.dart';
import '../../../services/daily_summary_rules.dart';
import 'tables/cached_candidates.dart';
import 'tables/daily_summaries.dart';
import 'tables/food_log_entries.dart';

part 'app_database.g.dart';
part 'daos/food_log_dao.dart';
part 'daos/daily_summary_dao.dart';

@DriftDatabase(
  tables: [FoodLogEntries, DailySummaries, CachedCandidates],
  daos: [FoodLogDao, DailySummaryDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (migrator) => migrator.createAll(),
        onUpgrade: (migrator, from, to) async {
          if (from < 2) {
            await migrator.addColumn(foodLogEntries, foodLogEntries.sourceType);
            await migrator.addColumn(
              foodLogEntries,
              foodLogEntries.brandedVsGeneric,
            );
            await migrator.addColumn(
              foodLogEntries,
              foodLogEntries.matchedBrandName,
            );
          }
          if (from < 3) {
            await migrator.addColumn(
              foodLogEntries,
              foodLogEntries.sourceDetailType,
            );
            await migrator.addColumn(foodLogEntries, foodLogEntries.sourceUrl);
            await migrator.addColumn(foodLogEntries, foodLogEntries.exactness);
          }
        },
      );

  domain.DailySummaryModel mapSummaryRow(DailySummary row) {
    final ratings = (jsonDecode(row.categoryRatingsJson) as List<dynamic>)
        .map((item) => DailyCategoryRating.fromJson(item as Map<String, dynamic>))
        .toList();
    return domain.DailySummaryModel(
      date: DateTime.parse(row.dateKey),
      averageHealthyEatingScore: row.averageHealthyEatingScore,
      averageDiabetesControlScore: row.averageDiabetesControlScore,
      totalFoodsLogged: row.totalFoodsLogged,
      categoryRatings: ratings,
    );
  }

  domain.FoodLogEntryModel mapFoodLogRow(FoodLogEntry row) {
    return domain.FoodLogEntryModel(
      id: row.id,
      createdAt: row.createdAt,
      mealType: MealTypeX.fromValue(row.mealType),
      inputMethod: InputMethod.text,
      originalUserInput: row.originalUserInput,
      confirmedFoodName: row.confirmedFoodName,
      profileId: row.profileId,
      sourceType: row.sourceType,
      brandedVsGeneric: row.brandedVsGeneric,
      matchedBrandName: row.matchedBrandName,
      sourceDetailType: row.sourceDetailType,
      sourceUrl: row.sourceUrl,
      exactness: row.exactness,
      portionLabel: row.portionLabel,
      portionGramsEstimate: row.portionGramsEstimate,
      healthyEatingScore: row.healthyEatingScore,
      diabetesControlScore: row.diabetesControlScore,
      explanation: row.explanation,
      alternativeSuggestion: row.alternativeSuggestion,
      confidence: row.confidence,
      nutritionSignals:
          NutritionSignals.fromJson(jsonDecode(row.nutritionSignalsJson)),
      tags: (jsonDecode(row.tagsJson) as List<dynamic>).cast<String>(),
      factorBreakdown: ScoringFactorBreakdown.fromJson(
        jsonDecode(row.factorBreakdownJson) as Map<String, dynamic>,
      ),
    );
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final Directory folder = await getApplicationDocumentsDirectory();
    final file = File(p.join(folder.path, 'healthy_food_tracker.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
