import '../domain/entities/daily_category_rating.dart';
import '../domain/entities/daily_summary.dart';
import '../domain/entities/food_log_entry.dart';
import '../domain/enums/rating_label.dart';

class DailySummaryRules {
  DailySummaryModel compute(DateTime date, List<FoodLogEntryModel> entries) {
    if (entries.isEmpty) {
      return DailySummaryModel(
        date: DateTime(date.year, date.month, date.day),
        averageHealthyEatingScore: 0,
        averageDiabetesControlScore: 0,
        totalFoodsLogged: 0,
        categoryRatings: _emptyCategories(),
      );
    }

    final averageHealthy = (entries
                .map((entry) => entry.healthyEatingScore)
                .reduce((a, b) => a + b) /
            entries.length)
        .round();
    final averageDiabetes = (entries
                .map((entry) => entry.diabetesControlScore)
                .reduce((a, b) => a + b) /
            entries.length)
        .round();

    return DailySummaryModel(
      date: DateTime(date.year, date.month, date.day),
      averageHealthyEatingScore: averageHealthy,
      averageDiabetesControlScore: averageDiabetes,
      totalFoodsLogged: entries.length,
      categoryRatings: [
        _bloodSugar(entries, averageDiabetes),
        _fibre(entries),
        _protein(entries),
        _carbQuality(entries),
        _processed(entries),
        _portionBalance(entries),
        _overall(entries, averageHealthy),
      ],
    );
  }

  DailyCategoryRating _bloodSugar(List<FoodLogEntryModel> entries, int avg) {
    final penalty = entries
            .where((entry) =>
                entry.nutritionSignals.liquidSugar ||
                entry.nutritionSignals.glycaemicImpact == 3)
            .length *
        6;
    return _rating(
      'Blood Sugar Friendliness',
      (avg - penalty).clamp(0, 100),
      "today's choices were more supportive of steadier blood sugar",
      'a few foods today may have pushed blood sugar up more quickly',
    );
  }

  DailyCategoryRating _fibre(List<FoodLogEntryModel> entries) => _rating(
        'Fibre Quality',
        ((entries
                        .where((entry) => entry.nutritionSignals.fibreLevel >= 2)
                        .length /
                    entries.length) *
                100)
            .round(),
        'you included plenty of fibre-supportive foods',
        'adding more wholegrain, fruit, veg, or beans could lift this',
      );

  DailyCategoryRating _protein(List<FoodLogEntryModel> entries) => _rating(
        'Protein Support',
        ((entries
                        .where((entry) => entry.nutritionSignals.proteinLevel >= 2)
                        .length /
                    entries.length) *
                100)
            .round(),
        'your meals had solid protein support',
        'one more protein-containing choice could make the day feel steadier',
      );

  DailyCategoryRating _carbQuality(List<FoodLogEntryModel> entries) => _rating(
        'Carb Quality',
        ((entries
                        .where((entry) =>
                            entry.nutritionSignals.carbQuality >= 2 &&
                            entry.nutritionSignals.wholegrainPresence >= 1)
                        .length /
                    entries.length) *
                100)
            .round(),
        'the day leaned towards better carbohydrate choices',
        'swapping one refined carbohydrate for a wholegrain option would help',
      );

  DailyCategoryRating _processed(List<FoodLogEntryModel> entries) => _rating(
        'Ultra-Processed Load',
        ((1 -
                    (entries
                            .where((entry) =>
                                entry.nutritionSignals.processingLevel >= 2)
                            .length /
                        entries.length)) *
                100)
            .round(),
        'the day stayed fairly light on ultra-processed foods',
        'cutting back on one processed snack or drink would improve this',
      );

  DailyCategoryRating _portionBalance(List<FoodLogEntryModel> entries) => _rating(
        'Portion Balance',
        ((1 -
                    (entries
                            .where((entry) =>
                                entry.nutritionSignals.portionEnergyDensity >= 2)
                            .length /
                        entries.length)) *
                100)
            .round(),
        'portion sizes looked fairly balanced overall',
        'a slightly lighter portion in one place could improve the balance',
      );

  DailyCategoryRating _overall(List<FoodLogEntryModel> entries, int averageHealthy) {
    final diversity = entries.expand((entry) => entry.tags).toSet().length;
    final balanceHits = entries
        .where((entry) => entry.nutritionSignals.mealBalanceSupport >= 2)
        .length;
    return _rating(
      'Overall Healthy Eating Pattern',
      (averageHealthy + diversity.clamp(0, 12) + (balanceHits * 2))
          .clamp(0, 100),
      'you are building a supportive overall pattern',
      'one more balanced meal or snack would strengthen the day',
    );
  }

  DailyCategoryRating _rating(
    String category,
    int score,
    String positiveText,
    String weakerText,
  ) {
    final label = _labelForScore(score);
    return DailyCategoryRating(
      category: category,
      ratingLabel: label,
      explanation: score >= 70
          ? '${label.label} — $positiveText.'
          : '${label.label} — $weakerText.',
    );
  }

  RatingLabel _labelForScore(int score) {
    if (score >= 85) return RatingLabel.excellent;
    if (score >= 70) return RatingLabel.good;
    if (score >= 55) return RatingLabel.fair;
    if (score >= 40) return RatingLabel.needsWork;
    return RatingLabel.poor;
  }

  List<DailyCategoryRating> _emptyCategories() {
    const names = [
      'Blood Sugar Friendliness',
      'Fibre Quality',
      'Protein Support',
      'Carb Quality',
      'Ultra-Processed Load',
      'Portion Balance',
      'Overall Healthy Eating Pattern',
    ];
    return names
        .map(
          (name) => const DailyCategoryRating(
            category: '',
            ratingLabel: RatingLabel.fair,
            explanation:
                'Log a few foods today and this will build into a clearer picture.',
          ),
        )
        .toList()
        .asMap()
        .entries
        .map(
          (entry) => DailyCategoryRating(
            category: names[entry.key],
            ratingLabel: entry.value.ratingLabel,
            explanation: entry.value.explanation,
          ),
        )
        .toList();
  }
}
