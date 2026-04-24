import 'daily_category_rating.dart';

class DailySummaryModel {
  const DailySummaryModel({
    required this.date,
    required this.averageHealthyEatingScore,
    required this.averageDiabetesControlScore,
    required this.totalFoodsLogged,
    required this.categoryRatings,
  });

  final DateTime date;
  final int averageHealthyEatingScore;
  final int averageDiabetesControlScore;
  final int totalFoodsLogged;
  final List<DailyCategoryRating> categoryRatings;
}
