import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../data/repositories/food_log_repository_impl.dart';
import '../../../domain/entities/daily_category_rating.dart';
import '../../../domain/enums/rating_label.dart';
import '../../../shared/widgets/app_page_scaffold.dart';
import '../../../shared/widgets/empty_state_card.dart';
import '../../../shared/widgets/score_chip.dart';

class DailySummaryScreen extends ConsumerWidget {
  const DailySummaryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repository = ref.watch(foodLogRepositoryProvider);
    return AppPageScaffold(
      title: 'Daily Summary',
      subtitle:
          'A steadier view of how today is adding up, with clear category ratings and one practical next step.',
      onBack: () => context.go('/'),
      child: StreamBuilder(
        stream: repository.watchTodaySummary(),
        builder: (context, snapshot) {
          final summary = snapshot.data;
          return ListView(
            children: [
              if (summary == null || summary.totalFoodsLogged == 0)
                const EmptyStateCard(
                  title: 'No summary yet',
                  message:
                      'As soon as you save today\'s first food entry, your daily summary will appear here.',
                )
              else ...[
                _SummaryHero(
                  healthyScore: summary.averageHealthyEatingScore,
                  diabetesScore: summary.averageDiabetesControlScore,
                  totalFoodsLogged: summary.totalFoodsLogged,
                ),
                const SizedBox(height: 20),
                Text(
                  'Today\'s category ratings',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                Text(
                  _improvementSuggestion(summary.categoryRatings),
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 16),
                ...summary.categoryRatings.map(
                  (rating) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _RatingBadge(label: rating.ratingLabel),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    rating.category,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                          fontWeight: FontWeight.w700,
                                        ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    rating.explanation,
                                    style:
                                        Theme.of(context).textTheme.bodyLarge,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }

  String _improvementSuggestion(List<DailyCategoryRating> ratings) {
    final weaker = ratings.where((rating) {
      final label = rating.ratingLabel;
      return label == RatingLabel.needsWork || label == RatingLabel.poor;
    }).toList();

    if (weaker.isEmpty) {
      return 'You are building a solid pattern today. One small improvement tomorrow could lift it even more.';
    }

    return 'A simple next step would be to focus on ${weaker.first.category.toLowerCase()} tomorrow.';
  }
}

class _SummaryHero extends StatelessWidget {
  const _SummaryHero({
    required this.healthyScore,
    required this.diabetesScore,
    required this.totalFoodsLogged,
  });

  final int healthyScore;
  final int diabetesScore;
  final int totalFoodsLogged;

  @override
  Widget build(BuildContext context) {
    final combinedScore = (healthyScore + diabetesScore) ~/ 2;
    final headline = switch (combinedScore) {
      >= 80 => 'A strong day overall',
      >= 65 => 'A steady day so far',
      >= 50 => 'A mixed day with good opportunities',
      _ => 'A gentle reset could help tomorrow',
    };

    final message = switch (combinedScore) {
      >= 80 =>
        'Excellent - today\'s choices were consistently supportive and balanced.',
      >= 65 =>
        'Good - you are building a solid pattern, and one small improvement could lift this even more.',
      >= 50 =>
        'Fair - there are some good pieces here, with room to make the next choice a little steadier.',
      _ =>
        'Needs attention - tomorrow is a fresh chance for one simpler, steadier swap.',
    };

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              headline,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 10),
            Text(
              message,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 18),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                ScoreChip(label: 'Healthy Eating', score: healthyScore),
                ScoreChip(label: 'Diabetes Control', score: diabetesScore),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: const Color(0xFFE8E0D1)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Foods logged',
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '$totalFoodsLogged',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _RatingBadge extends StatelessWidget {
  const _RatingBadge({required this.label});

  final RatingLabel label;

  @override
  Widget build(BuildContext context) {
    final colour = switch (label) {
      RatingLabel.excellent => const Color(0xFF2F7A5A),
      RatingLabel.good => const Color(0xFF5C8F49),
      RatingLabel.fair => const Color(0xFFB28A3B),
      RatingLabel.needsWork => const Color(0xFFD27B53),
      RatingLabel.poor => const Color(0xFFC05645),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: colour.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        label.label,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: colour,
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }
}
