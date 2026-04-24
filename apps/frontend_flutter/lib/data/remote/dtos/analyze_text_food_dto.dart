import '../../../domain/enums/meal_type.dart';

class AnalyzeTextFoodDto {
  const AnalyzeTextFoodDto({
    required this.text,
    required this.mealType,
  });

  final String text;
  final MealType mealType;

  Map<String, dynamic> toJson() => {
        'text': text,
        'meal_type': mealType.value,
        'locale': 'en-GB',
      };
}
