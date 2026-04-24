import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../domain/entities/food_analysis.dart';
import '../domain/entities/scored_food_result.dart';
import '../domain/enums/meal_type.dart';
import '../features/add_food/presentation/add_food_screen.dart';
import '../features/confirm_food/presentation/confirm_food_screen.dart';
import '../features/daily_log/presentation/daily_log_screen.dart';
import '../features/daily_summary/presentation/daily_summary_screen.dart';
import '../features/home/presentation/home_screen.dart';
import '../features/save_result/presentation/save_result_screen.dart';

class ConfirmFoodRouteData {
  const ConfirmFoodRouteData({
    required this.analysis,
    required this.mealType,
  });

  final FoodAnalysis analysis;
  final MealType mealType;
}

class SaveResultRouteData {
  const SaveResultRouteData({
    required this.result,
  });

  final ScoredFoodResult result;
}

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/add-food',
        builder: (context, state) => const AddFoodScreen(),
      ),
      GoRoute(
        path: '/confirm-food',
        builder: (_, state) {
          final extra = state.extra! as ConfirmFoodRouteData;
          return ConfirmFoodScreen(data: extra);
        },
      ),
      GoRoute(
        path: '/daily-log',
        builder: (context, state) => const DailyLogScreen(),
      ),
      GoRoute(
        path: '/daily-summary',
        builder: (context, state) => const DailySummaryScreen(),
      ),
      GoRoute(
        path: '/save-result',
        builder: (_, state) {
          final extra = state.extra! as SaveResultRouteData;
          return SaveResultScreen(data: extra);
        },
      ),
    ],
  );
});
