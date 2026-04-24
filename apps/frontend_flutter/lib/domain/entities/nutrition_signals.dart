class NutritionSignals {
  const NutritionSignals({
    required this.fibreLevel,
    required this.proteinLevel,
    required this.carbQuality,
    required this.glycaemicImpact,
    required this.addedSugarLevel,
    required this.liquidSugar,
    required this.processingLevel,
    required this.saturatedFatLevel,
    required this.vegetablePresence,
    required this.wholegrainPresence,
    required this.legumePresence,
    required this.fruitPresence,
    required this.portionEnergyDensity,
    required this.mealBalanceSupport,
  });

  final int fibreLevel;
  final int proteinLevel;
  final int carbQuality;
  final int glycaemicImpact;
  final int addedSugarLevel;
  final bool liquidSugar;
  final int processingLevel;
  final int saturatedFatLevel;
  final int vegetablePresence;
  final int wholegrainPresence;
  final int legumePresence;
  final int fruitPresence;
  final int portionEnergyDensity;
  final int mealBalanceSupport;

  factory NutritionSignals.fromJson(Map<String, dynamic> json) =>
      NutritionSignals(
        fibreLevel: json['fibre_level'] as int,
        proteinLevel: json['protein_level'] as int,
        carbQuality: json['carb_quality'] as int,
        glycaemicImpact: json['glycaemic_impact'] as int,
        addedSugarLevel: json['added_sugar_level'] as int,
        liquidSugar: json['liquid_sugar'] as bool,
        processingLevel: json['processing_level'] as int,
        saturatedFatLevel: json['saturated_fat_level'] as int,
        vegetablePresence: json['vegetable_presence'] as int,
        wholegrainPresence: json['wholegrain_presence'] as int,
        legumePresence: json['legume_presence'] as int,
        fruitPresence: json['fruit_presence'] as int,
        portionEnergyDensity: json['portion_energy_density'] as int,
        mealBalanceSupport: json['meal_balance_support'] as int,
      );

  Map<String, dynamic> toJson() => {
        'fibre_level': fibreLevel,
        'protein_level': proteinLevel,
        'carb_quality': carbQuality,
        'glycaemic_impact': glycaemicImpact,
        'added_sugar_level': addedSugarLevel,
        'liquid_sugar': liquidSugar,
        'processing_level': processingLevel,
        'saturated_fat_level': saturatedFatLevel,
        'vegetable_presence': vegetablePresence,
        'wholegrain_presence': wholegrainPresence,
        'legume_presence': legumePresence,
        'fruit_presence': fruitPresence,
        'portion_energy_density': portionEnergyDensity,
        'meal_balance_support': mealBalanceSupport,
      };
}
