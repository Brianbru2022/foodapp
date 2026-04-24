import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/utils/uk_formatters.dart';
import '../../../data/repositories/food_log_repository_impl.dart';
import '../../../domain/entities/food_log_entry.dart';
import '../../../domain/entities/scoring_factor_breakdown.dart';
import '../../../domain/enums/meal_type.dart';
import '../../../shared/widgets/app_page_scaffold.dart';
import '../../../shared/widgets/empty_state_card.dart';
import '../../../shared/widgets/score_chip.dart';
import '../../../shared/widgets/section_header.dart';
import '../../../shared/widgets/status_chip.dart';

class DailyLogScreen extends ConsumerWidget {
  const DailyLogScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repository = ref.watch(foodLogRepositoryProvider);
    return AppPageScaffold(
      title: 'Daily Log',
      subtitle:
          'Everything you have logged today, with scores and guidance in one place.',
      onBack: () => context.go('/'),
      child: StreamBuilder(
        stream: repository.watchTodayEntries(),
        builder: (context, snapshot) {
          final entries = snapshot.data ?? const [];
          return ListView(
            children: [
              if (entries.isEmpty)
                const EmptyStateCard(
                  title: 'Nothing logged yet',
                  message:
                      'Add a food and confirm it to start building today\'s log.',
                )
              else ...[
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SectionHeader(
                          title: 'Today\'s foods',
                          subtitle: 'A clear view of what you have logged so far.',
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${entries.length} items logged so far.',
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                ...entries.map(
                  (entry) => Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(28),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            entry.confirmedFoodName,
                                            style: Theme.of(context)
                                                .textTheme
                                                .headlineSmall
                                                ?.copyWith(
                                                  fontWeight: FontWeight.w700,
                                                ),
                                          ),
                                          if (entry.matchedBrandName case final brand?) ...[
                                            const SizedBox(height: 4),
                                            Text(
                                              brand,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyMedium
                                                  ?.copyWith(
                                                    color: const Color(0xFF5D695F),
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                            ),
                                          ],
                                          const SizedBox(height: 8),
                                          Text(
                                            '${entry.portionLabel} | ${entry.mealType.label} | ${UkFormatters.shortTime(entry.createdAt)}',
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyLarge,
                                          ),
                                          const SizedBox(height: 10),
                                          Wrap(
                                            spacing: 8,
                                            runSpacing: 8,
                                            children: [
                                              StatusChip(
                                                label: _sourceLabel(entry),
                                                tint: entry.sourceType == 'openfoodfacts'
                                                    ? const Color(0xFF3D6A8A)
                                                    : entry.sourceUrl != null
                                                        ? const Color(0xFF4F6986)
                                                    : const Color(0xFF7C6B57),
                                                icon: entry.sourceType == 'openfoodfacts'
                                                    ? Icons.verified_outlined
                                                    : entry.sourceUrl != null
                                                        ? Icons.link_rounded
                                                    : Icons.dataset_linked_outlined,
                                              ),
                                              StatusChip(
                                                label: entry.isBranded
                                                    ? 'Branded product'
                                                    : 'Generic food',
                                                tint: entry.isBranded
                                                    ? const Color(0xFF7D4E2D)
                                                    : const Color(0xFF5E6F64),
                                                icon: entry.isBranded
                                                    ? Icons.inventory_2_outlined
                                                    : Icons.restaurant_menu_rounded,
                                              ),
                                              if (entry.exactness case final exactness?)
                                                StatusChip(
                                                  label: _exactnessLabel(exactness),
                                                  tint: exactness == 'exact'
                                                      ? const Color(0xFF2C6E63)
                                                      : const Color(0xFF8A6A3D),
                                                  icon: exactness == 'exact'
                                                      ? Icons.check_circle_outline_rounded
                                                      : Icons.tune_rounded,
                                                ),
                                            ],
                                          ),
                                          if (entry.sourceDetailType != null ||
                                              entry.sourceUrl != null) ...[
                                            const SizedBox(height: 10),
                                            Text(
                                              _sourceDetailText(entry),
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall
                                                  ?.copyWith(
                                                    color: const Color(0xFF6A6A65),
                                                  ),
                                            ),
                                          ],
                                        ],
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 10,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFF1EEE6),
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Text(
                                        'Logged',
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelLarge,
                                      ),
                                    ),
                                  ],
                                ),
                            const SizedBox(height: 18),
                            Wrap(
                              spacing: 12,
                              runSpacing: 12,
                              children: [
                                ScoreChip(
                                  label: 'Healthy Eating',
                                  score: entry.healthyEatingScore,
                                ),
                                ScoreChip(
                                  label: 'Diabetes Control',
                                  score: entry.diabetesControlScore,
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),
                            Text(
                              'Why it scored this way',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              entry.explanation,
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                            const SizedBox(height: 18),
                            _FactorSection(
                              title: 'Helpful signals',
                              factors: [
                                ...entry.factorBreakdown.healthyEatingFactors,
                                ...entry.factorBreakdown.diabetesControlFactors,
                              ]
                                  .where((factor) => factor.points > 0)
                                  .take(4)
                                  .toList(),
                              positive: true,
                            ),
                            const SizedBox(height: 14),
                            _FactorSection(
                              title: 'Things to watch',
                              factors: [
                                ...entry.factorBreakdown.healthyEatingFactors,
                                ...entry.factorBreakdown.diabetesControlFactors,
                              ]
                                  .where((factor) => factor.points < 0)
                                  .take(4)
                                  .toList(),
                              positive: false,
                            ),
                            if (entry.alternativeSuggestion case final suggestion?)
                              Padding(
                                padding: const EdgeInsets.only(top: 18),
                                child: Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF3EEE3),
                                    borderRadius: BorderRadius.circular(18),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Better next time',
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleSmall,
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        suggestion,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyLarge,
                                      ),
                                    ],
                                  ),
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
}

String _sourceLabel(FoodLogEntryModel entry) {
  if (entry.sourceUrl != null && entry.sourceType == 'gemini_grounded') {
    return 'Web match';
  }
  if (entry.sourceType == 'openfoodfacts') {
    return 'Web match';
  }
  if (entry.sourceType == 'gemini_grounded') {
    return 'Description match';
  }
  if (entry.isFallbackInternal) {
    return 'Generic fallback';
  }
  return 'UK profile match';
}

String _exactnessLabel(String exactness) {
  switch (exactness) {
    case 'exact':
      return 'Exact match';
    case 'likely_variant':
      return 'Likely variant';
    case 'generic_fallback':
      return 'Generic fallback';
    default:
      return exactness;
  }
}

String _sourceDetailText(FoodLogEntryModel entry) {
  final detail = switch (entry.sourceDetailType) {
    'supplier' => 'Supplier page',
    'manufacturer' => 'Manufacturer page',
    'retailer' => 'Retailer page',
    'other' => 'Product page',
    _ => entry.sourceType == 'openfoodfacts'
        ? 'OpenFoodFacts'
        : 'Internal profile',
  };
  final host = (() {
    final raw = entry.sourceUrl;
    if (raw == null || raw.isEmpty) return null;
    final uri = Uri.tryParse(raw);
    final value = uri?.host;
    if (value == null || value.isEmpty) return null;
    return value.replaceFirst('www.', '');
  })();
  if (host != null) {
    return '$detail • $host';
  }
  return detail;
}

class _FactorSection extends StatelessWidget {
  const _FactorSection({
    required this.title,
    required this.factors,
    required this.positive,
  });

  final String title;
  final List<ScoreFactor> factors;
  final bool positive;

  @override
  Widget build(BuildContext context) {
    if (factors.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 10),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: factors
              .map(
                (factor) => Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: positive
                        ? const Color(0xFFE5F2EC)
                        : const Color(0xFFF8ECE7),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(factor.label),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}
