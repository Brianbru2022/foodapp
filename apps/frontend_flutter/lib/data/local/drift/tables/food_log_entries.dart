import 'package:drift/drift.dart';

class FoodLogEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get createdAt => dateTime()();
  TextColumn get mealType => text()();
  TextColumn get inputMethod => text()();
  TextColumn get originalUserInput => text()();
  TextColumn get confirmedFoodName => text()();
  TextColumn get profileId => text()();
  TextColumn get sourceType => text().withDefault(const Constant('internal_profile'))();
  TextColumn get brandedVsGeneric => text().withDefault(const Constant('generic'))();
  TextColumn get matchedBrandName => text().nullable()();
  TextColumn get sourceDetailType => text().nullable()();
  TextColumn get sourceUrl => text().nullable()();
  TextColumn get exactness => text().nullable()();
  TextColumn get portionLabel => text()();
  RealColumn get portionGramsEstimate => real()();
  IntColumn get healthyEatingScore => integer()();
  IntColumn get diabetesControlScore => integer()();
  TextColumn get explanation => text()();
  TextColumn get alternativeSuggestion => text().nullable()();
  RealColumn get confidence => real()();
  TextColumn get nutritionSignalsJson => text()();
  TextColumn get tagsJson => text()();
  TextColumn get factorBreakdownJson => text()();
}
