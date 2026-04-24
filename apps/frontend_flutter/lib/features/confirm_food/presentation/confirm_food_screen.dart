import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../domain/entities/food_candidate.dart';
import '../../../domain/entities/portion_option.dart';
import '../../../domain/enums/meal_type.dart';
import '../../../shared/widgets/app_page_scaffold.dart';
import '../../../shared/widgets/empty_state_card.dart';
import '../../../shared/widgets/food_candidate_card.dart';
import '../../../shared/widgets/status_chip.dart';
import '../application/confirm_food_controller.dart';

class ConfirmFoodScreen extends ConsumerStatefulWidget {
  const ConfirmFoodScreen({
    super.key,
    required this.data,
  });

  final ConfirmFoodRouteData data;

  @override
  ConsumerState<ConfirmFoodScreen> createState() => _ConfirmFoodScreenState();
}

class _ConfirmFoodScreenState extends ConsumerState<ConfirmFoodScreen> {
  late FoodCandidate _selectedCandidate;
  late String _portionLabel;
  late double _gramsEstimate;
  late MealType _mealType;

  @override
  void initState() {
    super.initState();
    _selectedCandidate = widget.data.analysis.candidates.first;
    final defaultPortion = _defaultPortionFor(_selectedCandidate);
    _portionLabel = defaultPortion.label;
    _gramsEstimate = defaultPortion.gramsEstimate;
    _mealType = widget.data.mealType;
  }

  PortionOption _defaultPortionFor(FoodCandidate candidate) {
    return candidate.portionOptions.firstWhere(
      (option) => option.isDefault,
      orElse: () => candidate.portionOptions.first,
    );
  }

  void _selectCandidate(FoodCandidate candidate) {
    setState(() {
      _selectedCandidate = candidate;
      final option = _defaultPortionFor(candidate);
      _portionLabel = option.label;
      _gramsEstimate = option.gramsEstimate;
    });
  }

  String _portionSectionTitle(FoodCandidate candidate) {
    if (candidate.isBranded) {
      return 'Choose the pack or serving size';
    }
    return 'Choose the portion size';
  }

  String _portionSectionHelper(FoodCandidate candidate) {
    if (candidate.isBranded) {
      return 'Pick the pack or serving that is closest to what you had before saving.';
    }
    return 'Please confirm the portion size before saving.';
  }

  Future<void> _save() async {
    try {
      final result =
          await ref.read(confirmFoodControllerProvider.notifier).scoreAndSave(
                analysis: widget.data.analysis,
                candidate: _selectedCandidate,
                portionLabel: _portionLabel,
                portionGramsEstimate: _gramsEstimate,
                mealType: _mealType,
              );
      if (!mounted) return;
      context.go('/save-result', extra: SaveResultRouteData(result: result));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('We could not save that entry. Please try again.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(confirmFoodControllerProvider);
    final candidates = widget.data.analysis.candidates.take(4).toList();
    final hasCandidates = candidates.isNotEmpty;

    return AppPageScaffold(
      title: 'Confirm Food',
      subtitle:
          'Review the suggested match, confirm the portion, and choose the meal type before saving.',
      onBack: () => context.go('/add-food'),
      child: ListView(
        children: [
          if (!hasCandidates)
            const EmptyStateCard(
              title: 'We need a bit more detail',
              message:
                  'We could not find a close enough match. Go back and try a clearer UK-style description.',
            )
          else ...[
            Card(
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.data.analysis.clarifyingQuestion ??
                          'Which of these is closest?',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'We think one of these is likely right, but we still want you to confirm the food and portion before saving.',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    if (widget.data.analysis.uncertaintyNotes.isNotEmpty) ...[
                      const SizedBox(height: 14),
                      ...widget.data.analysis.uncertaintyNotes.take(2).map(
                            (note) => Padding(
                              padding: const EdgeInsets.only(bottom: 6),
                              child: Text(note),
                            ),
                          ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Choose the closest match',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 10),
            ...candidates.map(
              (candidate) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: FoodCandidateCard(
                  candidate: candidate,
                  selected: _selectedCandidate.candidateId == candidate.candidateId,
                  onTap: () => _selectCandidate(candidate),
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
                    Text(
                      'Confirm the details',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _selectedCandidate.displayName,
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        StatusChip(
                          label: _selectedCandidate.typeBadgeLabel,
                          tint: _selectedCandidate.isBranded
                              ? const Color(0xFF7D4E2D)
                              : const Color(0xFF5E6F64),
                          icon: _selectedCandidate.isBranded
                              ? Icons.inventory_2_outlined
                              : Icons.restaurant_menu_rounded,
                        ),
                        StatusChip(
                          label: _selectedCandidate.sourceBadgeLabel,
                          tint: _selectedCandidate.isWebMatched ||
                                  _selectedCandidate.sourceType == 'openfoodfacts'
                              ? const Color(0xFF3D6A8A)
                              : const Color(0xFF7C6B57),
                          icon: _selectedCandidate.isWebMatched ||
                                  _selectedCandidate.sourceType == 'openfoodfacts'
                              ? Icons.verified_outlined
                              : Icons.dataset_linked_outlined,
                        ),
                        StatusChip(
                          label: _selectedCandidate.confidenceLabel,
                          tint: const Color(0xFF2C6E63),
                          icon: Icons.shield_outlined,
                        ),
                        if (_selectedCandidate.exactnessLabel.isNotEmpty)
                          StatusChip(
                            label: _selectedCandidate.exactnessLabel,
                            tint: _selectedCandidate.exactness == 'exact'
                                ? const Color(0xFF2C6E63)
                                : const Color(0xFF8A6A3D),
                            icon: _selectedCandidate.exactness == 'exact'
                                ? Icons.check_circle_outline_rounded
                                : Icons.rule_folder_outlined,
                          ),
                      ],
                    ),
                    if (_selectedCandidate.matchedBrandName case final brand?) ...[
                      const SizedBox(height: 12),
                      Text(
                        'Brand: $brand',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: const Color(0xFF5D695F),
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ],
                    if (_selectedCandidate.isBranded ||
                        _selectedCandidate.sourceHostLabel != null) ...[
                      const SizedBox(height: 12),
                      Text(
                        _selectedCandidate.isWebMatched
                            ? '${_selectedCandidate.sourceDetailLabel} • ${_selectedCandidate.sourceHostLabel ?? 'web source'}'
                            : _selectedCandidate.isFallbackInternal
                                ? 'Generic fallback from the internal UK food profile'
                                : _selectedCandidate.sourceDetailLabel,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: const Color(0xFF5D695F),
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ],
                    if (_selectedCandidate.sourceUrl case final sourceUrl?) ...[
                      const SizedBox(height: 6),
                      Text(
                        sourceUrl,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: const Color(0xFF6C706D),
                            ),
                      ),
                    ],
                    if (_selectedCandidate.nutritionHints.isNotEmpty) ...[
                      const SizedBox(height: 14),
                      Text(
                        'Why this match looks credible',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      ..._selectedCandidate.nutritionHints.take(2).map(
                            (hint) => Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: Text(
                                hint,
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ),
                          ),
                    ],
                    const SizedBox(height: 14),
                    Text(
                      _portionSectionTitle(_selectedCandidate),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: _selectedCandidate.portionOptions
                          .map(
                            (option) => ChoiceChip(
                              label: Text(
                                option.label,
                              ),
                              selected: _portionLabel == option.label,
                              onSelected: (_) {
                                setState(() {
                                  _portionLabel = option.label;
                                  _gramsEstimate = option.gramsEstimate;
                                });
                              },
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      _portionSectionHelper(_selectedCandidate),
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Selected: $_portionLabel (${_gramsEstimate.toStringAsFixed(0)} g)',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: const Color(0xFF5D695F),
                          ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Meal type',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: MealType.values
                          .where((item) => item != MealType.unknown)
                          .map(
                            (item) => ChoiceChip(
                              label: Text(item.label),
                              selected: _mealType == item,
                              onSelected: (_) {
                                setState(() => _mealType = item);
                              },
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: state.isLoading ? null : _save,
                        icon: const Icon(Icons.check_circle_outline_rounded),
                        label: const Text('Save food'),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: OutlinedButton(
                        onPressed: () => context.go('/add-food'),
                        child: const Text('None of these'),
                      ),
                    ),
                    if (state.isLoading) ...[
                      const SizedBox(height: 16),
                      const LinearProgressIndicator(),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
