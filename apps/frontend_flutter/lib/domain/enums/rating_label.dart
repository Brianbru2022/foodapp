enum RatingLabel { excellent, good, fair, needsWork, poor }

extension RatingLabelX on RatingLabel {
  String get label => switch (this) {
        RatingLabel.excellent => 'Excellent',
        RatingLabel.good => 'Good',
        RatingLabel.fair => 'Fair',
        RatingLabel.needsWork => 'Needs Work',
        RatingLabel.poor => 'Poor',
      };

  static RatingLabel fromLabel(String value) {
    return RatingLabel.values.firstWhere(
      (item) => item.label == value,
      orElse: () => RatingLabel.fair,
    );
  }
}
