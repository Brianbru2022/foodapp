import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../data/repositories/food_log_repository_impl.dart';
import '../../../domain/entities/daily_summary.dart';
import '../../../domain/entities/food_log_entry.dart';
import '../../../shared/widgets/app_page_scaffold.dart';
import '../../../shared/widgets/empty_state_card.dart';
import '../../../shared/widgets/feedback_callout.dart';
import '../../../shared/widgets/momentum_indicator.dart';
import '../../../shared/widgets/score_chip.dart';
import '../../../shared/widgets/section_header.dart';
import '../../../shared/widgets/summary_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repository = ref.watch(foodLogRepositoryProvider);
    return AppPageScaffold(
      title: 'Healthy Food Tracker',
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 8),
          child: TextButton.icon(
            onPressed: () => context.go('/daily-log'),
            icon: const Icon(Icons.view_list_rounded),
            label: const Text('Daily log'),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: TextButton.icon(
            onPressed: () => context.go('/daily-summary'),
            icon: const Icon(Icons.insights_rounded),
            label: const Text('Summary'),
          ),
        ),
      ],
      child: StreamBuilder(
        stream: repository.watchTodayEntries(),
        builder: (context, entriesSnapshot) {
          final entries = entriesSnapshot.data ?? const <FoodLogEntryModel>[];
          return StreamBuilder(
            stream: repository.watchTodaySummary(),
            builder: (context, summarySnapshot) {
              final summary = summarySnapshot.data;
              return ListView(
                children: [
                  SummaryCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SectionHeader(
                          title: _headline(summary),
                          subtitle: _motivationalSummary(summary, entries),
                          action: FilledButton.icon(
                            onPressed: () => context.go('/add-food'),
                            icon: const Icon(Icons.add_rounded),
                            label: const Text('Add food'),
                          ),
                        ),
                        const SizedBox(height: 18),
                        if (summary != null && summary.totalFoodsLogged > 0)
                          Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: [
                              SizedBox(
                                width: 320,
                                child: ScoreChip(
                                  label: 'Healthy Eating',
                                  score: summary.averageHealthyEatingScore,
                                  prominent: true,
                                ),
                              ),
                              SizedBox(
                                width: 320,
                                child: ScoreChip(
                                  label: 'Diabetes Control',
                                  score: summary.averageDiabetesControlScore,
                                  prominent: true,
                                ),
                              ),
                              MomentumIndicator(
                                label: 'Foods logged today',
                                value: '${summary.totalFoodsLogged}',
                                tint: const Color(0xFF2C6E63),
                              ),
                            ],
                          )
                        else
                          const EmptyStateCard(
                            title: 'Today is ready to start',
                            message:
                                'Log your first food to see today\'s scores, momentum, and practical nudges.',
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  if (entries.isNotEmpty) ...[
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(28),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SectionHeader(
                              title: 'Today\'s momentum',
                              subtitle:
                                  'A quick sense of how the day is building.',
                            ),
                            const SizedBox(height: 18),
                            Wrap(
                              spacing: 12,
                              runSpacing: 12,
                              children: [
                                MomentumIndicator(
                                  label: 'Meals logged',
                                  value: '${entries.length}',
                                  tint: const Color(0xFF2C6E63),
                                ),
                                MomentumIndicator(
                                  label: 'Fibre-positive choices',
                                  value: '${_fibrePositiveCount(entries)}',
                                  tint: const Color(0xFF5C8F49),
                                ),
                                MomentumIndicator(
                                  label: 'Blood-sugar-friendlier choices',
                                  value:
                                      '${_bloodSugarFriendlierCount(entries)}',
                                  tint: const Color(0xFFB4835B),
                                ),
                                MomentumIndicator(
                                  label: 'Later vs earlier today',
                                  value: _improvementVersusEarlier(entries),
                                  tint: const Color(0xFFC56A4A),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(28),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SectionHeader(
                            title: 'What to do next',
                            subtitle:
                                'Keep today easy to continue rather than perfect.',
                          ),
                          const SizedBox(height: 18),
                          FeedbackCallout(
                            title: 'Motivational summary',
                            message: _motivationalSummary(summary, entries),
                            tint: const Color(0xFF2C6E63),
                            icon: Icons.favorite_border_rounded,
                          ),
                          const SizedBox(height: 14),
                          FeedbackCallout(
                            title: 'Practical nudge',
                            message: _practicalNudge(summary, entries),
                            tint: const Color(0xFFB4835B),
                            icon: Icons.wb_sunny_outlined,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(28),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SectionHeader(
                            title: 'Recent foods',
                            subtitle: entries.isEmpty
                                ? 'Once you start logging, your recent foods will appear here for quicker repeat entry.'
                                : 'Tap a recent food to log something similar again.',
                          ),
                          const SizedBox(height: 16),
                          if (entries.isEmpty)
                            const EmptyStateCard(
                              title: 'No recent foods yet',
                              message:
                                  'Your most recent foods will appear here as quick shortcuts.',
                            )
                          else
                            Wrap(
                              spacing: 10,
                              runSpacing: 10,
                              children: entries
                                  .map((entry) => entry.confirmedFoodName)
                                  .toSet()
                                  .take(5)
                                  .map(
                                    (food) => ActionChip(
                                      label: Text(food),
                                      onPressed: () => context.go('/add-food'),
                                    ),
                                  )
                                  .toList(),
                            ),
                          const SizedBox(height: 18),
                          Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: [
                              OutlinedButton.icon(
                                onPressed: () => context.go('/daily-log'),
                                icon: const Icon(Icons.view_list_rounded),
                                label: const Text('View daily log'),
                              ),
                              OutlinedButton.icon(
                                onPressed: () => context.go('/daily-summary'),
                                icon: const Icon(Icons.insights_rounded),
                                label: const Text('View daily summary'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }

  String _headline(DailySummaryModel? summary) {
    if (summary == null || summary.totalFoodsLogged == 0) {
      return 'A calm way to log what you eat';
    }
    final combined =
        ((summary.averageHealthyEatingScore + summary.averageDiabetesControlScore) /
                2)
            .round();
    if (combined >= 80) return 'You are having a strong day so far';
    if (combined >= 65) return 'You are building a steady day';
    if (combined >= 50) return 'Today has some good building blocks';
    return 'Today can still finish more steadily';
  }

  String _motivationalSummary(
    DailySummaryModel? summary,
    List<FoodLogEntryModel> entries,
  ) {
    if (summary == null || summary.totalFoodsLogged == 0) {
      return 'Track today\'s choices, confirm food matches, and get practical, supportive guidance in plain English.';
    }
    if (summary.averageDiabetesControlScore >= 75) {
      return 'Today\'s choices are looking supportive of steadier blood sugar and a more balanced pattern.';
    }
    if (summary.averageHealthyEatingScore >= 70) {
      return 'You are building a solid pattern today, and one small improvement could lift it further.';
    }
    if (entries.length >= 3) {
      return 'You have already built useful momentum today, and the next choice is a chance to steady the pattern.';
    }
    return 'A simple next food choice could make the day feel more balanced.';
  }

  String _practicalNudge(
    DailySummaryModel? summary,
    List<FoodLogEntryModel> entries,
  ) {
    if (entries.isEmpty) {
      return 'Start with one real meal or snack you have had today. A simple first log is enough.';
    }
    final lowerFibre = entries.where((entry) => entry.nutritionSignals.fibreLevel < 2).length;
    if (lowerFibre >= entries.length / 2) {
      return 'A fibre-rich next choice, such as fruit, beans, or a wholegrain option, would help today\'s pattern.';
    }
    final sugaryDrinks = entries.where((entry) => entry.nutritionSignals.liquidSugar).length;
    if (sugaryDrinks > 0) {
      return 'A lower-sugar drink next time could make the day feel steadier without needing a big change.';
    }
    if (summary != null && summary.averageHealthyEatingScore < 65) {
      return 'Aim for one simpler, more balanced next choice rather than trying to improve everything at once.';
    }
    return 'Keeping the next choice simple and balanced would help you hold the momentum.';
  }

  int _fibrePositiveCount(List<FoodLogEntryModel> entries) {
    return entries.where((entry) => entry.nutritionSignals.fibreLevel >= 2).length;
  }

  int _bloodSugarFriendlierCount(List<FoodLogEntryModel> entries) {
    return entries
        .where(
          (entry) =>
              entry.diabetesControlScore >= 65 &&
              !entry.nutritionSignals.liquidSugar,
        )
        .length;
  }

  String _improvementVersusEarlier(List<FoodLogEntryModel> entries) {
    if (entries.length < 2) return 'Just getting started';
    final first = entries.last;
    final last = entries.first;
    final firstCombined =
        ((first.healthyEatingScore + first.diabetesControlScore) / 2).round();
    final lastCombined =
        ((last.healthyEatingScore + last.diabetesControlScore) / 2).round();
    final delta = lastCombined - firstCombined;
    if (delta >= 8) return 'Improving';
    if (delta <= -8) return 'A bit heavier';
    return 'Fairly steady';
  }
}
