enum MealType { breakfast, lunch, dinner, snack, drink, unknown }

extension MealTypeX on MealType {
  String get value => name;

  String get label => switch (this) {
        MealType.breakfast => 'Breakfast',
        MealType.lunch => 'Lunch',
        MealType.dinner => 'Dinner',
        MealType.snack => 'Snack',
        MealType.drink => 'Drink',
        MealType.unknown => 'Unknown',
      };

  static MealType fromValue(String? value) {
    return MealType.values.firstWhere(
      (item) => item.name == value,
      orElse: () => MealType.unknown,
    );
  }
}
