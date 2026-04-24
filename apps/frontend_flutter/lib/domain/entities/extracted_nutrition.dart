class ExtractedNutrition {
  const ExtractedNutrition({
    this.energyKcal,
    this.fatG,
    this.saturatesG,
    this.carbohydratesG,
    this.sugarsG,
    this.fibreG,
    this.proteinG,
    this.saltG,
  });

  final double? energyKcal;
  final double? fatG;
  final double? saturatesG;
  final double? carbohydratesG;
  final double? sugarsG;
  final double? fibreG;
  final double? proteinG;
  final double? saltG;

  bool get hasAnyValue =>
      energyKcal != null ||
      fatG != null ||
      saturatesG != null ||
      carbohydratesG != null ||
      sugarsG != null ||
      fibreG != null ||
      proteinG != null ||
      saltG != null;

  factory ExtractedNutrition.fromJson(Map<String, dynamic> json) =>
      ExtractedNutrition(
        energyKcal: (json['energy_kcal'] as num?)?.toDouble(),
        fatG: (json['fat_g'] as num?)?.toDouble(),
        saturatesG: (json['saturates_g'] as num?)?.toDouble(),
        carbohydratesG: (json['carbohydrates_g'] as num?)?.toDouble(),
        sugarsG: (json['sugars_g'] as num?)?.toDouble(),
        fibreG: (json['fibre_g'] as num?)?.toDouble(),
        proteinG: (json['protein_g'] as num?)?.toDouble(),
        saltG: (json['salt_g'] as num?)?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        'energy_kcal': energyKcal,
        'fat_g': fatG,
        'saturates_g': saturatesG,
        'carbohydrates_g': carbohydratesG,
        'sugars_g': sugarsG,
        'fibre_g': fibreG,
        'protein_g': proteinG,
        'salt_g': saltG,
      };
}
