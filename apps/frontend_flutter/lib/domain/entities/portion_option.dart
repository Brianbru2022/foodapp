class PortionOption {
  const PortionOption({
    required this.label,
    required this.gramsEstimate,
    required this.isDefault,
  });

  final String label;
  final double gramsEstimate;
  final bool isDefault;

  factory PortionOption.fromJson(Map<String, dynamic> json) => PortionOption(
        label: json['label'] as String,
        gramsEstimate: (json['grams_estimate'] as num).toDouble(),
        isDefault: json['is_default'] as bool? ?? false,
      );

  Map<String, dynamic> toJson() => {
        'label': label,
        'grams_estimate': gramsEstimate,
        'is_default': isDefault,
      };
}
