class ScoreFactor {
  const ScoreFactor({
    required this.key,
    required this.label,
    required this.impact,
    required this.points,
    required this.reason,
  });

  final String key;
  final String label;
  final String impact;
  final int points;
  final String reason;

  factory ScoreFactor.fromJson(Map<String, dynamic> json) => ScoreFactor(
        key: json['key'] as String,
        label: json['label'] as String,
        impact: json['impact'] as String,
        points: json['points'] as int,
        reason: json['reason'] as String,
      );

  Map<String, dynamic> toJson() => {
        'key': key,
        'label': label,
        'impact': impact,
        'points': points,
        'reason': reason,
      };
}

class ScoringFactorBreakdown {
  const ScoringFactorBreakdown({
    required this.healthyEatingFactors,
    required this.diabetesControlFactors,
  });

  final List<ScoreFactor> healthyEatingFactors;
  final List<ScoreFactor> diabetesControlFactors;

  factory ScoringFactorBreakdown.fromJson(Map<String, dynamic> json) =>
      ScoringFactorBreakdown(
        healthyEatingFactors:
            (json['healthy_eating_factors'] as List<dynamic>)
                .map((item) => ScoreFactor.fromJson(item as Map<String, dynamic>))
                .toList(),
        diabetesControlFactors:
            (json['diabetes_control_factors'] as List<dynamic>)
                .map((item) => ScoreFactor.fromJson(item as Map<String, dynamic>))
                .toList(),
      );

  Map<String, dynamic> toJson() => {
        'healthy_eating_factors':
            healthyEatingFactors.map((item) => item.toJson()).toList(),
        'diabetes_control_factors':
            diabetesControlFactors.map((item) => item.toJson()).toList(),
      };
}
