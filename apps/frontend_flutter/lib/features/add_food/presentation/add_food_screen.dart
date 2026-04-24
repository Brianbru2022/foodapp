import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:dio/dio.dart';

import '../../../app/router.dart';
import '../../../domain/enums/meal_type.dart';
import '../../../shared/widgets/app_page_scaffold.dart';
import '../application/manual_food_entry_controller.dart';
import 'manual_entry_panel.dart';

class AddFoodScreen extends ConsumerStatefulWidget {
  const AddFoodScreen({super.key});

  @override
  ConsumerState<AddFoodScreen> createState() => _AddFoodScreenState();
}

class _AddFoodScreenState extends ConsumerState<AddFoodScreen> {
  final _textController = TextEditingController();
  MealType _mealType = MealType.breakfast;
  static const _recentFoods = [
    'Beans on toast',
    'Large latte',
    'Tea with milk',
    'Chicken salad sandwich',
    'Packet of crisps',
  ];

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (_textController.text.trim().isEmpty) return;

    try {
      final analysis = await ref
          .read(manualFoodEntryControllerProvider.notifier)
          .analyze(text: _textController.text.trim(), mealType: _mealType);
      if (!mounted) return;
      context.push(
        '/confirm-food',
        extra: ConfirmFoodRouteData(analysis: analysis, mealType: _mealType),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_analysisErrorMessage(error)),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(manualFoodEntryControllerProvider);
    return AppPageScaffold(
      title: 'Add Food',
      subtitle:
          'Type what you had in plain UK English, then confirm the closest match before saving.',
      onBack: () => context.go('/'),
      maxWidth: 760,
      child: ListView(
        children: [
          ManualEntryPanel(
            controller: _textController,
            mealTypeDropdown: DropdownButtonFormField<MealType>(
              initialValue: _mealType,
              decoration: const InputDecoration(labelText: 'Meal type'),
              items: MealType.values
                  .where((item) => item != MealType.unknown)
                  .map(
                    (item) => DropdownMenuItem(
                      value: item,
                      child: Text(item.label),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() => _mealType = value);
                }
              },
            ),
            recentFoods: _recentFoods,
            onRecentFoodTap: (food) {
              setState(() {
                _textController.text = food;
                _textController.selection = TextSelection.fromPosition(
                  TextPosition(offset: _textController.text.length),
                );
              });
            },
            onSubmit: state.isLoading ? () {} : _submit,
          ),
          if (state.isLoading) ...[
            const SizedBox(height: 16),
            const Center(child: CircularProgressIndicator()),
          ],
        ],
      ),
    );
  }

  String _analysisErrorMessage(Object error) {
    if (error is DioException) {
      if (error.type == DioExceptionType.connectionTimeout ||
          error.type == DioExceptionType.sendTimeout ||
          error.type == DioExceptionType.receiveTimeout) {
        return 'That lookup took too long. Branded product searches can be slower, so please try again.';
      }
      if (error.response?.statusCode case final statusCode?) {
        return 'We could not analyse that just now (error $statusCode). Please try again.';
      }
      return 'We could not reach the food service just now. Please try again.';
    }
    return 'We could not analyse that just now. Please try again.';
  }
}
