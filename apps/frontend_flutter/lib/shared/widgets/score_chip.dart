import 'package:flutter/material.dart';

import 'paint_wash.dart';

class ScoreChip extends StatelessWidget {
  const ScoreChip({
    super.key,
    required this.label,
    required this.score,
    this.compact = false,
    this.prominent = false,
  });

  final String label;
  final int score;
  final bool compact;
  final bool prominent;

  @override
  Widget build(BuildContext context) {
    final (colour, tone) = switch (score) {
      >= 80 => (const Color(0xFF2F7A5A), 'Strong'),
      >= 65 => (const Color(0xFF5C8F49), 'Steady'),
      >= 50 => (const Color(0xFFB28A3B), 'Mixed'),
      _ => (const Color(0xFFC56A4A), 'Lower'),
    };
    final labelStyle = Theme.of(context).textTheme.labelLarge?.copyWith(
          color: colour,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.1,
        );
    final scoreStyle = (prominent
            ? Theme.of(context).textTheme.headlineMedium
            : Theme.of(context).textTheme.headlineSmall)
        ?.copyWith(
          fontWeight: FontWeight.w800,
          color: const Color(0xFF22302C),
        );
    final denominatorStyle =
        (prominent
                ? Theme.of(context).textTheme.titleLarge
                : Theme.of(context).textTheme.titleMedium)
            ?.copyWith(
          color: const Color(0xFF4E5A55),
          fontWeight: FontWeight.w600,
        );

    return ConstrainedBox(
      constraints: BoxConstraints(
        minWidth: prominent ? 280 : 0,
        minHeight: prominent ? 148 : 0,
      ),
      child: PaintWash(
        base: const Color(0xFFFFFCF7),
        tint: colour,
        borderRadius: BorderRadius.circular(20),
        borderColor: colour.withValues(alpha: 0.14),
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 14 : prominent ? 24 : 18,
          vertical: compact ? 12 : prominent ? 22 : 16,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: labelStyle,
            ),
            SizedBox(height: prominent ? 14 : 8),
            Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '$score',
                  style: scoreStyle,
                ),
                const SizedBox(width: 4),
                Text(
                  '/100',
                  style: denominatorStyle,
                ),
              ],
            ),
            if (!compact) ...[
              SizedBox(height: prominent ? 10 : 6),
              Text(
                tone,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: colour,
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
