import 'package:drift/drift.dart';

class DailySummaries extends Table {
  TextColumn get dateKey => text()();
  IntColumn get averageHealthyEatingScore => integer()();
  IntColumn get averageDiabetesControlScore => integer()();
  IntColumn get totalFoodsLogged => integer()();
  TextColumn get categoryRatingsJson => text()();

  @override
  Set<Column<Object>> get primaryKey => {dateKey};
}
