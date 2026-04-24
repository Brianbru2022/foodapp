import 'food_candidate.dart';

class FoodAnalysis {
  const FoodAnalysis({
    required this.analysisId,
    required this.originalInput,
    required this.needsUserConfirmation,
    required this.clarifyingQuestion,
    required this.candidates,
    required this.uncertaintyNotes,
  });

  final String analysisId;
  final String originalInput;
  final bool needsUserConfirmation;
  final String? clarifyingQuestion;
  final List<FoodCandidate> candidates;
  final List<String> uncertaintyNotes;

  factory FoodAnalysis.fromJson(Map<String, dynamic> json) => FoodAnalysis(
        analysisId: json['analysis_id'] as String,
        originalInput: json['original_input'] as String,
        needsUserConfirmation: json['needs_user_confirmation'] as bool,
        clarifyingQuestion: json['clarifying_question'] as String?,
        candidates: (json['candidates'] as List<dynamic>)
            .map((item) => FoodCandidate.fromJson(item as Map<String, dynamic>))
            .toList(),
        uncertaintyNotes:
            (json['uncertainty_notes'] as List<dynamic>).cast<String>(),
      );
}
