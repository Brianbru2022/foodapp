import 'nutrition_signals.dart';
import 'portion_option.dart';

class ResolvedFoodProfile {
  const ResolvedFoodProfile({
    required this.profileId,
    required this.canonicalName,
    required this.displayName,
    required this.ukFoodAliases,
    required this.category,
    required this.brandedVsGeneric,
    required this.defaultUkPortions,
    required this.nutritionSignals,
    required this.swapSuggestions,
    required this.tags,
  });

  final String profileId;
  final String canonicalName;
  final String displayName;
  final List<String> ukFoodAliases;
  final String category;
  final String brandedVsGeneric;
  final List<PortionOption> defaultUkPortions;
  final NutritionSignals nutritionSignals;
  final List<String> swapSuggestions;
  final List<String> tags;
}
