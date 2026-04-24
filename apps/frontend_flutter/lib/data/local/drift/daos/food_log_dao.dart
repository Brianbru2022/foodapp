part of '../app_database.dart';

@DriftAccessor(tables: [FoodLogEntries])
class FoodLogDao extends DatabaseAccessor<AppDatabase> with _$FoodLogDaoMixin {
  FoodLogDao(super.db);

  Stream<List<domain.FoodLogEntryModel>> watchTodayEntries() {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day);
    final end = start.add(const Duration(days: 1));
    final query = select(foodLogEntries)
      ..where((tbl) => tbl.createdAt.isBetweenValues(start, end))
      ..orderBy([(tbl) => OrderingTerm.desc(tbl.createdAt)]);
    return query.watch().map((rows) => rows.map(db.mapFoodLogRow).toList());
  }
}
