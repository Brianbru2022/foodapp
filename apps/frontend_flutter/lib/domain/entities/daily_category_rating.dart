import '../enums/rating_label.dart';

class DailyCategoryRating {
  const DailyCategoryRating({
    required this.category,
    required this.ratingLabel,
    required this.explanation,
  });

  final String category;
  final RatingLabel ratingLabel;
  final String explanation;

  factory DailyCategoryRating.fromJson(Map<String, dynamic> json) =>
      DailyCategoryRating(
        category: json['category'] as String,
        ratingLabel: RatingLabelX.fromLabel(json['rating_label'] as String),
        explanation: json['explanation'] as String,
      );

  Map<String, dynamic> toJson() => {
        'category': category,
        'rating_label': ratingLabel.label,
        'explanation': explanation,
      };
}
