part of '../app_database.dart';

@DriftAccessor(tables: [DailySummaries])
class DailySummaryDao extends DatabaseAccessor<AppDatabase>
    with _$DailySummaryDaoMixin {
  DailySummaryDao(super.db);

  Stream<domain.DailySummaryModel> watchTodaySummary() {
    final dateKey = _todayKey();
    final query = select(dailySummaries)..where((tbl) => tbl.dateKey.equals(dateKey));
    return query.watchSingleOrNull().map((row) {
      if (row != null) {
        return db.mapSummaryRow(row);
      }
      return DailySummaryRules().compute(DateTime.now(), const []);
    });
  }

  String _todayKey() {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day).toIso8601String();
  }
}
