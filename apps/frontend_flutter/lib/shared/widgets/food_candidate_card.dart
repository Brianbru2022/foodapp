import 'package:flutter/material.dart';

import '../../domain/entities/food_candidate.dart';
import 'paint_wash.dart';
import 'status_chip.dart';

class FoodCandidateCard extends StatelessWidget {
  const FoodCandidateCard({
    super.key,
    required this.candidate,
    required this.selected,
    required this.onTap,
  });

  final FoodCandidate candidate;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    const primaryTint = Color(0xFF2C6E63);
    const neutralTint = Color(0xFFB9A48D);
    final tint = selected ? primaryTint : neutralTint;
    final surfaceBase =
        selected ? const Color(0xFFFFFBF6) : const Color(0xFFFFFEFB);
    final borderColour =
        selected ? primaryTint.withValues(alpha: 0.28) : const Color(0xFFE7E0D4);
    final titleStyle = Theme.of(context).textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w700,
          color: const Color(0xFF23312E),
        );

    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: onTap,
      child: PaintWash(
        base: surfaceBase,
        tint: tint,
        padding: const EdgeInsets.all(20),
        borderRadius: BorderRadius.circular(24),
        borderColor: borderColour,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(
                    color: selected
                        ? primaryTint.withValues(alpha: 0.14)
                        : const Color(0xFFF4F0E8),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    Icons.fastfood_rounded,
                    color: selected ? primaryTint : const Color(0xFF7D7468),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          StatusChip(
                            label: candidate.typeBadgeLabel,
                            tint: candidate.isBranded
                                ? const Color(0xFF7D4E2D)
                                : const Color(0xFF5E6F64),
                            icon: candidate.isBranded
                                ? Icons.inventory_2_outlined
                                : Icons.restaurant_menu_rounded,
                          ),
                          StatusChip(
                            label: candidate.sourceBadgeLabel,
                            tint: candidate.sourceType == 'openfoodfacts'
                                ? const Color(0xFF3D6A8A)
                                : candidate.isGeminiGrounded
                                    ? const Color(0xFF6B5C8D)
                                    : const Color(0xFF7C6B57),
                            icon: candidate.sourceType == 'openfoodfacts'
                                ? Icons.verified_outlined
                                : candidate.isGeminiGrounded
                                    ? Icons.travel_explore_outlined
                                    : Icons.dataset_linked_outlined,
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        candidate.displayName,
                        style: titleStyle,
                      ),
                      if (candidate.matchedBrandName case final brand?) ...[
                        const SizedBox(height: 4),
                        Text(
                          brand,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: const Color(0xFF5D695F),
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ] else ...[
                        const SizedBox(height: 6),
                      ],
                      Text(
                        candidate.isWebMatched
                            ? '${candidate.sourceDetailLabel} matched for this product.'
                            : candidate.isGeminiGrounded
                                ? 'We understood the item, but could not verify a matching product listing.'
                                : candidate.isFallbackInternal
                                ? 'Closest wording: ${candidate.matchedAlias}'
                                : candidate.isBranded
                                    ? 'Branded packaged match'
                                    : 'Generic UK food match',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: const Color(0xFF5D695F),
                            ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(
                    color: selected
                        ? primaryTint.withValues(alpha: 0.12)
                        : const Color(0xFFF3EEE5),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        candidate.confidenceLabel,
                        style: Theme.of(context).textTheme.labelMedium?.copyWith(
                              color: selected ? primaryTint : const Color(0xFF615B54),
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                      Text(
                        candidate.isWebMatched
                            ? (candidate.exactnessLabel.isNotEmpty
                                ? candidate.exactnessLabel
                                : 'Web source found')
                            : candidate.isFallbackInternal
                                ? 'Using the closest internal match'
                                : candidate.sourceType == 'openfoodfacts'
                                    ? 'Product data available'
                                    : 'Profile match available',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: const Color(0xFF6B665F),
                            ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: Text(
                    candidate.requiresConfirmation
                        ? candidate.isBranded
                            ? candidate.isWebMatched
                                ? 'Please confirm the product, source, and pack size before saving.'
                                : 'Please confirm the product and pack size before saving.'
                            : candidate.isGeminiGrounded
                                ? 'Please confirm this item before saving. We have not substituted it with another food.'
                                : 'Please confirm this food and portion before saving.'
                        : 'Ready to confirm.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: const Color(0xFF36433E),
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ),
                const SizedBox(width: 12),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: selected ? primaryTint : Colors.transparent,
                    border: Border.all(
                      color: selected ? primaryTint : const Color(0xFFCFC6B8),
                      width: 2,
                    ),
                  ),
                  child: selected
                      ? const Icon(
                          Icons.check_rounded,
                          size: 14,
                          color: Colors.white,
                        )
                      : null,
                ),
              ],
            ),
            if (candidate.matchReasons.isNotEmpty) ...[
              const SizedBox(height: 10),
              Text(
                candidate.matchReasons.first,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: const Color(0xFF5F685F),
                    ),
              ),
            ],
            if (candidate.isWebMatched ||
                candidate.sourceHostLabel != null ||
                candidate.nutritionHints.isNotEmpty) ...[
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  if (candidate.sourceHostLabel case final host?)
                    StatusChip(
                      label: host,
                      tint: const Color(0xFF5B6477),
                      icon: Icons.link_rounded,
                    ),
                  if (candidate.exactnessLabel.isNotEmpty)
                    StatusChip(
                      label: candidate.exactnessLabel,
                      tint: candidate.exactness == 'exact'
                          ? const Color(0xFF2C6E63)
                          : const Color(0xFF8A6A3D),
                      icon: candidate.exactness == 'exact'
                          ? Icons.verified_rounded
                          : Icons.tune_rounded,
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
