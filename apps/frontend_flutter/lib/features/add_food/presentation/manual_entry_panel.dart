import 'package:flutter/material.dart';

import '../../../shared/widgets/section_header.dart';

class ManualEntryPanel extends StatelessWidget {
  const ManualEntryPanel({
    super.key,
    required this.controller,
    required this.mealTypeDropdown,
    required this.onSubmit,
    required this.recentFoods,
    required this.onRecentFoodTap,
  });

  final TextEditingController controller;
  final Widget mealTypeDropdown;
  final VoidCallback onSubmit;
  final List<String> recentFoods;
  final ValueChanged<String> onRecentFoodTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(
              title: 'Manual food entry',
              subtitle:
                  'Describe what you had in plain UK English. We will suggest the closest match, then you can confirm the portion before saving.',
            ),
            const SizedBox(height: 24),
            TextField(
              controller: controller,
              autofocus: true,
              minLines: 5,
              maxLines: 7,
              textInputAction: TextInputAction.done,
              decoration: const InputDecoration(
                hintText:
                    'Example: 2 slices of white toast with jam\nExample: large latte\nExample: beans on toast',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Helpful tip: include a portion when you can, such as "1 bowl", "2 slices", or "large".',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: const Color(0xFF5E675E),
                  ),
            ),
            const SizedBox(height: 20),
            mealTypeDropdown,
            const SizedBox(height: 24),
            if (recentFoods.isNotEmpty) ...[
              Text(
                'Recent food ideas',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: recentFoods
                    .map(
                      (food) => ActionChip(
                        label: Text(food),
                        onPressed: () => onRecentFoodTap(food),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 28),
            ],
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: onSubmit,
                icon: const Icon(Icons.search_rounded),
                label: const Text('Find food match'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
