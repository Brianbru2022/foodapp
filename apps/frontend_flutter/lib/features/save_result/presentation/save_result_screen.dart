import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../domain/entities/extracted_nutrition.dart';
import '../../../shared/widgets/app_page_scaffold.dart';
import '../../../shared/widgets/feedback_callout.dart';
import '../../../shared/widgets/score_chip.dart';
import '../../../shared/widgets/section_header.dart';
import '../../../shared/widgets/summary_card.dart';

class SaveResultScreen extends StatelessWidget {
  const SaveResultScreen({
    super.key,
    required this.data,
  });

  final SaveResultRouteData data;

  @override
  Widget build(BuildContext context) {
    final result = data.result;
    final healthyComment = result.healthyEatingComment;
    final diabetesComment = result.diabetesControlComment;
    return AppPageScaffold(
      title: 'Food Saved',
      subtitle:
          'Your entry has been saved and scored, and you can keep logging or review today\'s log.',
      onBack: () => context.go('/daily-log'),
      maxWidth: 760,
      child: ListView(
        children: [
          SummaryCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader(
                  title: 'Saved successfully',
                  subtitle:
                      'Your food has been added to today\'s log and scored straight away.',
                ),
                const SizedBox(height: 18),
                Text(
                  result.confirmedFoodName,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 18),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    ConstrainedBox(
                      constraints: const BoxConstraints(minWidth: 220),
                      child: ScoreChip(
                        label: 'Healthy Eating',
                        score: result.healthyEatingScore,
                      ),
                    ),
                    ConstrainedBox(
                      constraints: const BoxConstraints(minWidth: 220),
                      child: ScoreChip(
                        label: 'Diabetes Control',
                        score: result.diabetesControlScore,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                if (healthyComment != null || diabetesComment != null)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8F4EC),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: const Color(0xFFE6DCCB)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (healthyComment != null)
                          _AxisComment(
                            title: 'Healthy Eating',
                            message: healthyComment,
                          ),
                        if (healthyComment != null && diabetesComment != null) ...[
                          const SizedBox(height: 14),
                          const Divider(height: 1),
                          const SizedBox(height: 14),
                        ],
                        if (diabetesComment != null)
                          _AxisComment(
                            title: 'Diabetes Control',
                            message: diabetesComment,
                          ),
                      ],
                    ),
                  ),
                if ((result.nutritionPerServing?.hasAnyValue ?? false) ||
                    (result.nutritionPer100g?.hasAnyValue ?? false)) ...[
                  const SizedBox(height: 18),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFBF8F2),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: const Color(0xFFE7DECE)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Nutrition details',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Shown when product nutrition was available from a matched product source.',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: const Color(0xFF5B655F),
                              ),
                        ),
                        if (result.nutritionPerServing?.hasAnyValue ?? false) ...[
                          const SizedBox(height: 14),
                          _NutritionBlock(
                            title:
                                'Per serving${result.nutritionServingLabel != null ? ' (${result.nutritionServingLabel})' : ''}',
                            nutrition: result.nutritionPerServing!,
                          ),
                        ],
                        if ((result.nutritionPerServing?.hasAnyValue ?? false) &&
                            (result.nutritionPer100g?.hasAnyValue ?? false))
                          const SizedBox(height: 14),
                        if (result.nutritionPer100g?.hasAnyValue ?? false)
                          _NutritionBlock(
                            title: 'Per 100 g/ml',
                            nutrition: result.nutritionPer100g!,
                          ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 22),
                Text(
                  'Why it scored this way',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  result.explanation,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                if (result.alternativeSuggestion case final suggestion?) ...[
                  const SizedBox(height: 18),
                  FeedbackCallout(
                    title: 'Better next time',
                    message: suggestion,
                    tint: const Color(0xFFB4835B),
                    icon: Icons.swap_horiz_rounded,
                  ),
                ],
                const SizedBox(height: 22),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    FilledButton.icon(
                      onPressed: () => context.go('/add-food'),
                      icon: const Icon(Icons.add_rounded),
                      label: const Text('Add another food'),
                    ),
                    OutlinedButton.icon(
                      onPressed: () => context.go('/daily-log'),
                      icon: const Icon(Icons.view_list_rounded),
                      label: const Text('View daily log'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AxisComment extends StatelessWidget {
  const _AxisComment({
    required this.title,
    required this.message,
  });

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: const Color(0xFF27322E),
              ),
        ),
        const SizedBox(height: 6),
        Text(
          message,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: const Color(0xFF43504B),
              ),
        ),
      ],
    );
  }
}

class _NutritionBlock extends StatelessWidget {
  const _NutritionBlock({
    required this.title,
    required this.nutrition,
  });

  final String title;
  final ExtractedNutrition nutrition;

  @override
  Widget build(BuildContext context) {
    final items = <String>[
      if (nutrition.energyKcal != null) 'Energy ${_fmt(nutrition.energyKcal!)} kcal',
      if (nutrition.carbohydratesG != null) 'Carbs ${_fmt(nutrition.carbohydratesG!)} g',
      if (nutrition.sugarsG != null) 'Sugars ${_fmt(nutrition.sugarsG!)} g',
      if (nutrition.fibreG != null) 'Fibre ${_fmt(nutrition.fibreG!)} g',
      if (nutrition.proteinG != null) 'Protein ${_fmt(nutrition.proteinG!)} g',
      if (nutrition.fatG != null) 'Fat ${_fmt(nutrition.fatG!)} g',
      if (nutrition.saturatesG != null) 'Saturates ${_fmt(nutrition.saturatesG!)} g',
      if (nutrition.saltG != null) 'Salt ${_fmt(nutrition.saltG!)} g',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: items
              .map(
                (item) => Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFFFFF),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFFE7E0D3)),
                  ),
                  child: Text(item),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}

String _fmt(double value) {
  if (value == value.roundToDouble()) {
    return value.toStringAsFixed(0);
  }
  return value.toStringAsFixed(1);
}
