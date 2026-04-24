import 'portion_option.dart';

class FoodCandidate {
  const FoodCandidate({
    required this.candidateId,
    required this.profileId,
    required this.displayName,
    required this.matchedAlias,
    required this.sourceType,
    required this.brandedVsGeneric,
    required this.matchedBrandName,
    required this.confidence,
    required this.requiresConfirmation,
    required this.portionOptions,
    required this.sourceDetailType,
    required this.sourceUrl,
    required this.exactness,
    required this.nutritionHints,
    required this.matchReasons,
  });

  final String candidateId;
  final String profileId;
  final String displayName;
  final String matchedAlias;
  final String sourceType;
  final String brandedVsGeneric;
  final String? matchedBrandName;
  final double confidence;
  final bool requiresConfirmation;
  final List<PortionOption> portionOptions;
  final String? sourceDetailType;
  final String? sourceUrl;
  final String? exactness;
  final List<String> nutritionHints;
  final List<String> matchReasons;

  bool get isBranded => brandedVsGeneric == 'branded';
  bool get isGeneric => brandedVsGeneric == 'generic';
  bool get isFallbackInternal =>
      sourceType == 'internal_profile' && confidence < 0.6;
  bool get isGeminiGrounded => sourceType == 'gemini_grounded';
  bool get isWebMatched => sourceType == 'gemini_grounded' && sourceUrl != null;

  String get confidenceLabel => switch ((confidence * 100).round()) {
        >= 80 => 'High confidence',
        >= 60 => 'Medium confidence',
        _ => 'Low confidence',
      };

  String get sourceBadgeLabel => switch (sourceType) {
        'gemini_grounded' when sourceUrl != null => 'Web match',
        'openfoodfacts' => 'Web match',
        'gemini_grounded' => 'Description match',
        _ when isFallbackInternal => 'Generic fallback',
        _ => 'Matched from UK food profile',
      };

  String get typeBadgeLabel => switch (brandedVsGeneric) {
        'branded' => 'Branded Product',
        _ => 'Generic Food',
      };

  String get sourceDetailLabel => switch (sourceDetailType) {
        'supplier' => 'Supplier page',
        'manufacturer' => 'Manufacturer page',
        'retailer' => 'Retailer page',
        'other' => 'Other product page',
        _ => sourceType == 'openfoodfacts'
            ? 'OpenFoodFacts'
            : isFallbackInternal
                ? 'Internal UK profile'
                : 'Food description',
      };

  String get exactnessLabel => switch (exactness) {
        'exact' => 'Exact match',
        'likely_variant' => 'Likely variant',
        'generic_fallback' => 'Generic fallback',
        _ => '',
      };

  String? get sourceHostLabel {
    final raw = sourceUrl;
    if (raw == null || raw.isEmpty) return null;
    final uri = Uri.tryParse(raw);
    final host = uri?.host;
    if (host == null || host.isEmpty) return null;
    return host.replaceFirst('www.', '');
  }

  factory FoodCandidate.fromJson(Map<String, dynamic> json) => FoodCandidate(
        candidateId: json['candidate_id'] as String,
        profileId: json['profile_id'] as String,
        displayName: json['display_name'] as String,
        matchedAlias: json['matched_alias'] as String,
        sourceType: json['source_type'] as String? ?? 'internal_profile',
        brandedVsGeneric: json['branded_vs_generic'] as String? ?? 'generic',
        matchedBrandName: json['matched_brand_name'] as String?,
        confidence: (json['confidence'] as num).toDouble(),
        requiresConfirmation: json['requires_confirmation'] as bool,
        portionOptions: (json['portion_options'] as List<dynamic>)
            .map((item) => PortionOption.fromJson(item as Map<String, dynamic>))
            .toList(),
        sourceDetailType: json['source_detail_type'] as String?,
        sourceUrl: json['source_url'] as String?,
        exactness: json['exactness'] as String?,
        nutritionHints:
            (json['nutrition_hints'] as List<dynamic>? ?? const []).cast<String>(),
        matchReasons: (json['match_reasons'] as List<dynamic>).cast<String>(),
      );
}
