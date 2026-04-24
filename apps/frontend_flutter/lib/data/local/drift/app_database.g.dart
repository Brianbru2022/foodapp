// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $FoodLogEntriesTable extends FoodLogEntries
    with TableInfo<$FoodLogEntriesTable, FoodLogEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FoodLogEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mealTypeMeta = const VerificationMeta(
    'mealType',
  );
  @override
  late final GeneratedColumn<String> mealType = GeneratedColumn<String>(
    'meal_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _inputMethodMeta = const VerificationMeta(
    'inputMethod',
  );
  @override
  late final GeneratedColumn<String> inputMethod = GeneratedColumn<String>(
    'input_method',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _originalUserInputMeta = const VerificationMeta(
    'originalUserInput',
  );
  @override
  late final GeneratedColumn<String> originalUserInput =
      GeneratedColumn<String>(
        'original_user_input',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _confirmedFoodNameMeta = const VerificationMeta(
    'confirmedFoodName',
  );
  @override
  late final GeneratedColumn<String> confirmedFoodName =
      GeneratedColumn<String>(
        'confirmed_food_name',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceTypeMeta = const VerificationMeta(
    'sourceType',
  );
  @override
  late final GeneratedColumn<String> sourceType = GeneratedColumn<String>(
    'source_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('internal_profile'),
  );
  static const VerificationMeta _brandedVsGenericMeta = const VerificationMeta(
    'brandedVsGeneric',
  );
  @override
  late final GeneratedColumn<String> brandedVsGeneric = GeneratedColumn<String>(
    'branded_vs_generic',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('generic'),
  );
  static const VerificationMeta _matchedBrandNameMeta = const VerificationMeta(
    'matchedBrandName',
  );
  @override
  late final GeneratedColumn<String> matchedBrandName = GeneratedColumn<String>(
    'matched_brand_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceDetailTypeMeta = const VerificationMeta(
    'sourceDetailType',
  );
  @override
  late final GeneratedColumn<String> sourceDetailType = GeneratedColumn<String>(
    'source_detail_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceUrlMeta = const VerificationMeta(
    'sourceUrl',
  );
  @override
  late final GeneratedColumn<String> sourceUrl = GeneratedColumn<String>(
    'source_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _exactnessMeta = const VerificationMeta(
    'exactness',
  );
  @override
  late final GeneratedColumn<String> exactness = GeneratedColumn<String>(
    'exactness',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _portionLabelMeta = const VerificationMeta(
    'portionLabel',
  );
  @override
  late final GeneratedColumn<String> portionLabel = GeneratedColumn<String>(
    'portion_label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _portionGramsEstimateMeta =
      const VerificationMeta('portionGramsEstimate');
  @override
  late final GeneratedColumn<double> portionGramsEstimate =
      GeneratedColumn<double>(
        'portion_grams_estimate',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _healthyEatingScoreMeta =
      const VerificationMeta('healthyEatingScore');
  @override
  late final GeneratedColumn<int> healthyEatingScore = GeneratedColumn<int>(
    'healthy_eating_score',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diabetesControlScoreMeta =
      const VerificationMeta('diabetesControlScore');
  @override
  late final GeneratedColumn<int> diabetesControlScore = GeneratedColumn<int>(
    'diabetes_control_score',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _explanationMeta = const VerificationMeta(
    'explanation',
  );
  @override
  late final GeneratedColumn<String> explanation = GeneratedColumn<String>(
    'explanation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _alternativeSuggestionMeta =
      const VerificationMeta('alternativeSuggestion');
  @override
  late final GeneratedColumn<String> alternativeSuggestion =
      GeneratedColumn<String>(
        'alternative_suggestion',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _confidenceMeta = const VerificationMeta(
    'confidence',
  );
  @override
  late final GeneratedColumn<double> confidence = GeneratedColumn<double>(
    'confidence',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nutritionSignalsJsonMeta =
      const VerificationMeta('nutritionSignalsJson');
  @override
  late final GeneratedColumn<String> nutritionSignalsJson =
      GeneratedColumn<String>(
        'nutrition_signals_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _tagsJsonMeta = const VerificationMeta(
    'tagsJson',
  );
  @override
  late final GeneratedColumn<String> tagsJson = GeneratedColumn<String>(
    'tags_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _factorBreakdownJsonMeta =
      const VerificationMeta('factorBreakdownJson');
  @override
  late final GeneratedColumn<String> factorBreakdownJson =
      GeneratedColumn<String>(
        'factor_breakdown_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    mealType,
    inputMethod,
    originalUserInput,
    confirmedFoodName,
    profileId,
    sourceType,
    brandedVsGeneric,
    matchedBrandName,
    sourceDetailType,
    sourceUrl,
    exactness,
    portionLabel,
    portionGramsEstimate,
    healthyEatingScore,
    diabetesControlScore,
    explanation,
    alternativeSuggestion,
    confidence,
    nutritionSignalsJson,
    tagsJson,
    factorBreakdownJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'food_log_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<FoodLogEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('meal_type')) {
      context.handle(
        _mealTypeMeta,
        mealType.isAcceptableOrUnknown(data['meal_type']!, _mealTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_mealTypeMeta);
    }
    if (data.containsKey('input_method')) {
      context.handle(
        _inputMethodMeta,
        inputMethod.isAcceptableOrUnknown(
          data['input_method']!,
          _inputMethodMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_inputMethodMeta);
    }
    if (data.containsKey('original_user_input')) {
      context.handle(
        _originalUserInputMeta,
        originalUserInput.isAcceptableOrUnknown(
          data['original_user_input']!,
          _originalUserInputMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_originalUserInputMeta);
    }
    if (data.containsKey('confirmed_food_name')) {
      context.handle(
        _confirmedFoodNameMeta,
        confirmedFoodName.isAcceptableOrUnknown(
          data['confirmed_food_name']!,
          _confirmedFoodNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_confirmedFoodNameMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('source_type')) {
      context.handle(
        _sourceTypeMeta,
        sourceType.isAcceptableOrUnknown(data['source_type']!, _sourceTypeMeta),
      );
    }
    if (data.containsKey('branded_vs_generic')) {
      context.handle(
        _brandedVsGenericMeta,
        brandedVsGeneric.isAcceptableOrUnknown(
          data['branded_vs_generic']!,
          _brandedVsGenericMeta,
        ),
      );
    }
    if (data.containsKey('matched_brand_name')) {
      context.handle(
        _matchedBrandNameMeta,
        matchedBrandName.isAcceptableOrUnknown(
          data['matched_brand_name']!,
          _matchedBrandNameMeta,
        ),
      );
    }
    if (data.containsKey('source_detail_type')) {
      context.handle(
        _sourceDetailTypeMeta,
        sourceDetailType.isAcceptableOrUnknown(
          data['source_detail_type']!,
          _sourceDetailTypeMeta,
        ),
      );
    }
    if (data.containsKey('source_url')) {
      context.handle(
        _sourceUrlMeta,
        sourceUrl.isAcceptableOrUnknown(data['source_url']!, _sourceUrlMeta),
      );
    }
    if (data.containsKey('exactness')) {
      context.handle(
        _exactnessMeta,
        exactness.isAcceptableOrUnknown(data['exactness']!, _exactnessMeta),
      );
    }
    if (data.containsKey('portion_label')) {
      context.handle(
        _portionLabelMeta,
        portionLabel.isAcceptableOrUnknown(
          data['portion_label']!,
          _portionLabelMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_portionLabelMeta);
    }
    if (data.containsKey('portion_grams_estimate')) {
      context.handle(
        _portionGramsEstimateMeta,
        portionGramsEstimate.isAcceptableOrUnknown(
          data['portion_grams_estimate']!,
          _portionGramsEstimateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_portionGramsEstimateMeta);
    }
    if (data.containsKey('healthy_eating_score')) {
      context.handle(
        _healthyEatingScoreMeta,
        healthyEatingScore.isAcceptableOrUnknown(
          data['healthy_eating_score']!,
          _healthyEatingScoreMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_healthyEatingScoreMeta);
    }
    if (data.containsKey('diabetes_control_score')) {
      context.handle(
        _diabetesControlScoreMeta,
        diabetesControlScore.isAcceptableOrUnknown(
          data['diabetes_control_score']!,
          _diabetesControlScoreMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_diabetesControlScoreMeta);
    }
    if (data.containsKey('explanation')) {
      context.handle(
        _explanationMeta,
        explanation.isAcceptableOrUnknown(
          data['explanation']!,
          _explanationMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_explanationMeta);
    }
    if (data.containsKey('alternative_suggestion')) {
      context.handle(
        _alternativeSuggestionMeta,
        alternativeSuggestion.isAcceptableOrUnknown(
          data['alternative_suggestion']!,
          _alternativeSuggestionMeta,
        ),
      );
    }
    if (data.containsKey('confidence')) {
      context.handle(
        _confidenceMeta,
        confidence.isAcceptableOrUnknown(data['confidence']!, _confidenceMeta),
      );
    } else if (isInserting) {
      context.missing(_confidenceMeta);
    }
    if (data.containsKey('nutrition_signals_json')) {
      context.handle(
        _nutritionSignalsJsonMeta,
        nutritionSignalsJson.isAcceptableOrUnknown(
          data['nutrition_signals_json']!,
          _nutritionSignalsJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nutritionSignalsJsonMeta);
    }
    if (data.containsKey('tags_json')) {
      context.handle(
        _tagsJsonMeta,
        tagsJson.isAcceptableOrUnknown(data['tags_json']!, _tagsJsonMeta),
      );
    } else if (isInserting) {
      context.missing(_tagsJsonMeta);
    }
    if (data.containsKey('factor_breakdown_json')) {
      context.handle(
        _factorBreakdownJsonMeta,
        factorBreakdownJson.isAcceptableOrUnknown(
          data['factor_breakdown_json']!,
          _factorBreakdownJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_factorBreakdownJsonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FoodLogEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FoodLogEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      mealType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meal_type'],
      )!,
      inputMethod: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}input_method'],
      )!,
      originalUserInput: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}original_user_input'],
      )!,
      confirmedFoodName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}confirmed_food_name'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      sourceType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_type'],
      )!,
      brandedVsGeneric: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}branded_vs_generic'],
      )!,
      matchedBrandName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}matched_brand_name'],
      ),
      sourceDetailType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_detail_type'],
      ),
      sourceUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_url'],
      ),
      exactness: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exactness'],
      ),
      portionLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}portion_label'],
      )!,
      portionGramsEstimate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}portion_grams_estimate'],
      )!,
      healthyEatingScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}healthy_eating_score'],
      )!,
      diabetesControlScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}diabetes_control_score'],
      )!,
      explanation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}explanation'],
      )!,
      alternativeSuggestion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alternative_suggestion'],
      ),
      confidence: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}confidence'],
      )!,
      nutritionSignalsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nutrition_signals_json'],
      )!,
      tagsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tags_json'],
      )!,
      factorBreakdownJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}factor_breakdown_json'],
      )!,
    );
  }

  @override
  $FoodLogEntriesTable createAlias(String alias) {
    return $FoodLogEntriesTable(attachedDatabase, alias);
  }
}

class FoodLogEntry extends DataClass implements Insertable<FoodLogEntry> {
  final int id;
  final DateTime createdAt;
  final String mealType;
  final String inputMethod;
  final String originalUserInput;
  final String confirmedFoodName;
  final String profileId;
  final String sourceType;
  final String brandedVsGeneric;
  final String? matchedBrandName;
  final String? sourceDetailType;
  final String? sourceUrl;
  final String? exactness;
  final String portionLabel;
  final double portionGramsEstimate;
  final int healthyEatingScore;
  final int diabetesControlScore;
  final String explanation;
  final String? alternativeSuggestion;
  final double confidence;
  final String nutritionSignalsJson;
  final String tagsJson;
  final String factorBreakdownJson;
  const FoodLogEntry({
    required this.id,
    required this.createdAt,
    required this.mealType,
    required this.inputMethod,
    required this.originalUserInput,
    required this.confirmedFoodName,
    required this.profileId,
    required this.sourceType,
    required this.brandedVsGeneric,
    this.matchedBrandName,
    this.sourceDetailType,
    this.sourceUrl,
    this.exactness,
    required this.portionLabel,
    required this.portionGramsEstimate,
    required this.healthyEatingScore,
    required this.diabetesControlScore,
    required this.explanation,
    this.alternativeSuggestion,
    required this.confidence,
    required this.nutritionSignalsJson,
    required this.tagsJson,
    required this.factorBreakdownJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['meal_type'] = Variable<String>(mealType);
    map['input_method'] = Variable<String>(inputMethod);
    map['original_user_input'] = Variable<String>(originalUserInput);
    map['confirmed_food_name'] = Variable<String>(confirmedFoodName);
    map['profile_id'] = Variable<String>(profileId);
    map['source_type'] = Variable<String>(sourceType);
    map['branded_vs_generic'] = Variable<String>(brandedVsGeneric);
    if (!nullToAbsent || matchedBrandName != null) {
      map['matched_brand_name'] = Variable<String>(matchedBrandName);
    }
    if (!nullToAbsent || sourceDetailType != null) {
      map['source_detail_type'] = Variable<String>(sourceDetailType);
    }
    if (!nullToAbsent || sourceUrl != null) {
      map['source_url'] = Variable<String>(sourceUrl);
    }
    if (!nullToAbsent || exactness != null) {
      map['exactness'] = Variable<String>(exactness);
    }
    map['portion_label'] = Variable<String>(portionLabel);
    map['portion_grams_estimate'] = Variable<double>(portionGramsEstimate);
    map['healthy_eating_score'] = Variable<int>(healthyEatingScore);
    map['diabetes_control_score'] = Variable<int>(diabetesControlScore);
    map['explanation'] = Variable<String>(explanation);
    if (!nullToAbsent || alternativeSuggestion != null) {
      map['alternative_suggestion'] = Variable<String>(alternativeSuggestion);
    }
    map['confidence'] = Variable<double>(confidence);
    map['nutrition_signals_json'] = Variable<String>(nutritionSignalsJson);
    map['tags_json'] = Variable<String>(tagsJson);
    map['factor_breakdown_json'] = Variable<String>(factorBreakdownJson);
    return map;
  }

  FoodLogEntriesCompanion toCompanion(bool nullToAbsent) {
    return FoodLogEntriesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      mealType: Value(mealType),
      inputMethod: Value(inputMethod),
      originalUserInput: Value(originalUserInput),
      confirmedFoodName: Value(confirmedFoodName),
      profileId: Value(profileId),
      sourceType: Value(sourceType),
      brandedVsGeneric: Value(brandedVsGeneric),
      matchedBrandName: matchedBrandName == null && nullToAbsent
          ? const Value.absent()
          : Value(matchedBrandName),
      sourceDetailType: sourceDetailType == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceDetailType),
      sourceUrl: sourceUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceUrl),
      exactness: exactness == null && nullToAbsent
          ? const Value.absent()
          : Value(exactness),
      portionLabel: Value(portionLabel),
      portionGramsEstimate: Value(portionGramsEstimate),
      healthyEatingScore: Value(healthyEatingScore),
      diabetesControlScore: Value(diabetesControlScore),
      explanation: Value(explanation),
      alternativeSuggestion: alternativeSuggestion == null && nullToAbsent
          ? const Value.absent()
          : Value(alternativeSuggestion),
      confidence: Value(confidence),
      nutritionSignalsJson: Value(nutritionSignalsJson),
      tagsJson: Value(tagsJson),
      factorBreakdownJson: Value(factorBreakdownJson),
    );
  }

  factory FoodLogEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FoodLogEntry(
      id: serializer.fromJson<int>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      mealType: serializer.fromJson<String>(json['mealType']),
      inputMethod: serializer.fromJson<String>(json['inputMethod']),
      originalUserInput: serializer.fromJson<String>(json['originalUserInput']),
      confirmedFoodName: serializer.fromJson<String>(json['confirmedFoodName']),
      profileId: serializer.fromJson<String>(json['profileId']),
      sourceType: serializer.fromJson<String>(json['sourceType']),
      brandedVsGeneric: serializer.fromJson<String>(json['brandedVsGeneric']),
      matchedBrandName: serializer.fromJson<String?>(json['matchedBrandName']),
      sourceDetailType: serializer.fromJson<String?>(json['sourceDetailType']),
      sourceUrl: serializer.fromJson<String?>(json['sourceUrl']),
      exactness: serializer.fromJson<String?>(json['exactness']),
      portionLabel: serializer.fromJson<String>(json['portionLabel']),
      portionGramsEstimate: serializer.fromJson<double>(
        json['portionGramsEstimate'],
      ),
      healthyEatingScore: serializer.fromJson<int>(json['healthyEatingScore']),
      diabetesControlScore: serializer.fromJson<int>(
        json['diabetesControlScore'],
      ),
      explanation: serializer.fromJson<String>(json['explanation']),
      alternativeSuggestion: serializer.fromJson<String?>(
        json['alternativeSuggestion'],
      ),
      confidence: serializer.fromJson<double>(json['confidence']),
      nutritionSignalsJson: serializer.fromJson<String>(
        json['nutritionSignalsJson'],
      ),
      tagsJson: serializer.fromJson<String>(json['tagsJson']),
      factorBreakdownJson: serializer.fromJson<String>(
        json['factorBreakdownJson'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'mealType': serializer.toJson<String>(mealType),
      'inputMethod': serializer.toJson<String>(inputMethod),
      'originalUserInput': serializer.toJson<String>(originalUserInput),
      'confirmedFoodName': serializer.toJson<String>(confirmedFoodName),
      'profileId': serializer.toJson<String>(profileId),
      'sourceType': serializer.toJson<String>(sourceType),
      'brandedVsGeneric': serializer.toJson<String>(brandedVsGeneric),
      'matchedBrandName': serializer.toJson<String?>(matchedBrandName),
      'sourceDetailType': serializer.toJson<String?>(sourceDetailType),
      'sourceUrl': serializer.toJson<String?>(sourceUrl),
      'exactness': serializer.toJson<String?>(exactness),
      'portionLabel': serializer.toJson<String>(portionLabel),
      'portionGramsEstimate': serializer.toJson<double>(portionGramsEstimate),
      'healthyEatingScore': serializer.toJson<int>(healthyEatingScore),
      'diabetesControlScore': serializer.toJson<int>(diabetesControlScore),
      'explanation': serializer.toJson<String>(explanation),
      'alternativeSuggestion': serializer.toJson<String?>(
        alternativeSuggestion,
      ),
      'confidence': serializer.toJson<double>(confidence),
      'nutritionSignalsJson': serializer.toJson<String>(nutritionSignalsJson),
      'tagsJson': serializer.toJson<String>(tagsJson),
      'factorBreakdownJson': serializer.toJson<String>(factorBreakdownJson),
    };
  }

  FoodLogEntry copyWith({
    int? id,
    DateTime? createdAt,
    String? mealType,
    String? inputMethod,
    String? originalUserInput,
    String? confirmedFoodName,
    String? profileId,
    String? sourceType,
    String? brandedVsGeneric,
    Value<String?> matchedBrandName = const Value.absent(),
    Value<String?> sourceDetailType = const Value.absent(),
    Value<String?> sourceUrl = const Value.absent(),
    Value<String?> exactness = const Value.absent(),
    String? portionLabel,
    double? portionGramsEstimate,
    int? healthyEatingScore,
    int? diabetesControlScore,
    String? explanation,
    Value<String?> alternativeSuggestion = const Value.absent(),
    double? confidence,
    String? nutritionSignalsJson,
    String? tagsJson,
    String? factorBreakdownJson,
  }) => FoodLogEntry(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    mealType: mealType ?? this.mealType,
    inputMethod: inputMethod ?? this.inputMethod,
    originalUserInput: originalUserInput ?? this.originalUserInput,
    confirmedFoodName: confirmedFoodName ?? this.confirmedFoodName,
    profileId: profileId ?? this.profileId,
    sourceType: sourceType ?? this.sourceType,
    brandedVsGeneric: brandedVsGeneric ?? this.brandedVsGeneric,
    matchedBrandName: matchedBrandName.present
        ? matchedBrandName.value
        : this.matchedBrandName,
    sourceDetailType: sourceDetailType.present
        ? sourceDetailType.value
        : this.sourceDetailType,
    sourceUrl: sourceUrl.present ? sourceUrl.value : this.sourceUrl,
    exactness: exactness.present ? exactness.value : this.exactness,
    portionLabel: portionLabel ?? this.portionLabel,
    portionGramsEstimate: portionGramsEstimate ?? this.portionGramsEstimate,
    healthyEatingScore: healthyEatingScore ?? this.healthyEatingScore,
    diabetesControlScore: diabetesControlScore ?? this.diabetesControlScore,
    explanation: explanation ?? this.explanation,
    alternativeSuggestion: alternativeSuggestion.present
        ? alternativeSuggestion.value
        : this.alternativeSuggestion,
    confidence: confidence ?? this.confidence,
    nutritionSignalsJson: nutritionSignalsJson ?? this.nutritionSignalsJson,
    tagsJson: tagsJson ?? this.tagsJson,
    factorBreakdownJson: factorBreakdownJson ?? this.factorBreakdownJson,
  );
  FoodLogEntry copyWithCompanion(FoodLogEntriesCompanion data) {
    return FoodLogEntry(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      mealType: data.mealType.present ? data.mealType.value : this.mealType,
      inputMethod: data.inputMethod.present
          ? data.inputMethod.value
          : this.inputMethod,
      originalUserInput: data.originalUserInput.present
          ? data.originalUserInput.value
          : this.originalUserInput,
      confirmedFoodName: data.confirmedFoodName.present
          ? data.confirmedFoodName.value
          : this.confirmedFoodName,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      sourceType: data.sourceType.present
          ? data.sourceType.value
          : this.sourceType,
      brandedVsGeneric: data.brandedVsGeneric.present
          ? data.brandedVsGeneric.value
          : this.brandedVsGeneric,
      matchedBrandName: data.matchedBrandName.present
          ? data.matchedBrandName.value
          : this.matchedBrandName,
      sourceDetailType: data.sourceDetailType.present
          ? data.sourceDetailType.value
          : this.sourceDetailType,
      sourceUrl: data.sourceUrl.present ? data.sourceUrl.value : this.sourceUrl,
      exactness: data.exactness.present ? data.exactness.value : this.exactness,
      portionLabel: data.portionLabel.present
          ? data.portionLabel.value
          : this.portionLabel,
      portionGramsEstimate: data.portionGramsEstimate.present
          ? data.portionGramsEstimate.value
          : this.portionGramsEstimate,
      healthyEatingScore: data.healthyEatingScore.present
          ? data.healthyEatingScore.value
          : this.healthyEatingScore,
      diabetesControlScore: data.diabetesControlScore.present
          ? data.diabetesControlScore.value
          : this.diabetesControlScore,
      explanation: data.explanation.present
          ? data.explanation.value
          : this.explanation,
      alternativeSuggestion: data.alternativeSuggestion.present
          ? data.alternativeSuggestion.value
          : this.alternativeSuggestion,
      confidence: data.confidence.present
          ? data.confidence.value
          : this.confidence,
      nutritionSignalsJson: data.nutritionSignalsJson.present
          ? data.nutritionSignalsJson.value
          : this.nutritionSignalsJson,
      tagsJson: data.tagsJson.present ? data.tagsJson.value : this.tagsJson,
      factorBreakdownJson: data.factorBreakdownJson.present
          ? data.factorBreakdownJson.value
          : this.factorBreakdownJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FoodLogEntry(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('mealType: $mealType, ')
          ..write('inputMethod: $inputMethod, ')
          ..write('originalUserInput: $originalUserInput, ')
          ..write('confirmedFoodName: $confirmedFoodName, ')
          ..write('profileId: $profileId, ')
          ..write('sourceType: $sourceType, ')
          ..write('brandedVsGeneric: $brandedVsGeneric, ')
          ..write('matchedBrandName: $matchedBrandName, ')
          ..write('sourceDetailType: $sourceDetailType, ')
          ..write('sourceUrl: $sourceUrl, ')
          ..write('exactness: $exactness, ')
          ..write('portionLabel: $portionLabel, ')
          ..write('portionGramsEstimate: $portionGramsEstimate, ')
          ..write('healthyEatingScore: $healthyEatingScore, ')
          ..write('diabetesControlScore: $diabetesControlScore, ')
          ..write('explanation: $explanation, ')
          ..write('alternativeSuggestion: $alternativeSuggestion, ')
          ..write('confidence: $confidence, ')
          ..write('nutritionSignalsJson: $nutritionSignalsJson, ')
          ..write('tagsJson: $tagsJson, ')
          ..write('factorBreakdownJson: $factorBreakdownJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    createdAt,
    mealType,
    inputMethod,
    originalUserInput,
    confirmedFoodName,
    profileId,
    sourceType,
    brandedVsGeneric,
    matchedBrandName,
    sourceDetailType,
    sourceUrl,
    exactness,
    portionLabel,
    portionGramsEstimate,
    healthyEatingScore,
    diabetesControlScore,
    explanation,
    alternativeSuggestion,
    confidence,
    nutritionSignalsJson,
    tagsJson,
    factorBreakdownJson,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FoodLogEntry &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.mealType == this.mealType &&
          other.inputMethod == this.inputMethod &&
          other.originalUserInput == this.originalUserInput &&
          other.confirmedFoodName == this.confirmedFoodName &&
          other.profileId == this.profileId &&
          other.sourceType == this.sourceType &&
          other.brandedVsGeneric == this.brandedVsGeneric &&
          other.matchedBrandName == this.matchedBrandName &&
          other.sourceDetailType == this.sourceDetailType &&
          other.sourceUrl == this.sourceUrl &&
          other.exactness == this.exactness &&
          other.portionLabel == this.portionLabel &&
          other.portionGramsEstimate == this.portionGramsEstimate &&
          other.healthyEatingScore == this.healthyEatingScore &&
          other.diabetesControlScore == this.diabetesControlScore &&
          other.explanation == this.explanation &&
          other.alternativeSuggestion == this.alternativeSuggestion &&
          other.confidence == this.confidence &&
          other.nutritionSignalsJson == this.nutritionSignalsJson &&
          other.tagsJson == this.tagsJson &&
          other.factorBreakdownJson == this.factorBreakdownJson);
}

class FoodLogEntriesCompanion extends UpdateCompanion<FoodLogEntry> {
  final Value<int> id;
  final Value<DateTime> createdAt;
  final Value<String> mealType;
  final Value<String> inputMethod;
  final Value<String> originalUserInput;
  final Value<String> confirmedFoodName;
  final Value<String> profileId;
  final Value<String> sourceType;
  final Value<String> brandedVsGeneric;
  final Value<String?> matchedBrandName;
  final Value<String?> sourceDetailType;
  final Value<String?> sourceUrl;
  final Value<String?> exactness;
  final Value<String> portionLabel;
  final Value<double> portionGramsEstimate;
  final Value<int> healthyEatingScore;
  final Value<int> diabetesControlScore;
  final Value<String> explanation;
  final Value<String?> alternativeSuggestion;
  final Value<double> confidence;
  final Value<String> nutritionSignalsJson;
  final Value<String> tagsJson;
  final Value<String> factorBreakdownJson;
  const FoodLogEntriesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.mealType = const Value.absent(),
    this.inputMethod = const Value.absent(),
    this.originalUserInput = const Value.absent(),
    this.confirmedFoodName = const Value.absent(),
    this.profileId = const Value.absent(),
    this.sourceType = const Value.absent(),
    this.brandedVsGeneric = const Value.absent(),
    this.matchedBrandName = const Value.absent(),
    this.sourceDetailType = const Value.absent(),
    this.sourceUrl = const Value.absent(),
    this.exactness = const Value.absent(),
    this.portionLabel = const Value.absent(),
    this.portionGramsEstimate = const Value.absent(),
    this.healthyEatingScore = const Value.absent(),
    this.diabetesControlScore = const Value.absent(),
    this.explanation = const Value.absent(),
    this.alternativeSuggestion = const Value.absent(),
    this.confidence = const Value.absent(),
    this.nutritionSignalsJson = const Value.absent(),
    this.tagsJson = const Value.absent(),
    this.factorBreakdownJson = const Value.absent(),
  });
  FoodLogEntriesCompanion.insert({
    this.id = const Value.absent(),
    required DateTime createdAt,
    required String mealType,
    required String inputMethod,
    required String originalUserInput,
    required String confirmedFoodName,
    required String profileId,
    this.sourceType = const Value.absent(),
    this.brandedVsGeneric = const Value.absent(),
    this.matchedBrandName = const Value.absent(),
    this.sourceDetailType = const Value.absent(),
    this.sourceUrl = const Value.absent(),
    this.exactness = const Value.absent(),
    required String portionLabel,
    required double portionGramsEstimate,
    required int healthyEatingScore,
    required int diabetesControlScore,
    required String explanation,
    this.alternativeSuggestion = const Value.absent(),
    required double confidence,
    required String nutritionSignalsJson,
    required String tagsJson,
    required String factorBreakdownJson,
  }) : createdAt = Value(createdAt),
       mealType = Value(mealType),
       inputMethod = Value(inputMethod),
       originalUserInput = Value(originalUserInput),
       confirmedFoodName = Value(confirmedFoodName),
       profileId = Value(profileId),
       portionLabel = Value(portionLabel),
       portionGramsEstimate = Value(portionGramsEstimate),
       healthyEatingScore = Value(healthyEatingScore),
       diabetesControlScore = Value(diabetesControlScore),
       explanation = Value(explanation),
       confidence = Value(confidence),
       nutritionSignalsJson = Value(nutritionSignalsJson),
       tagsJson = Value(tagsJson),
       factorBreakdownJson = Value(factorBreakdownJson);
  static Insertable<FoodLogEntry> custom({
    Expression<int>? id,
    Expression<DateTime>? createdAt,
    Expression<String>? mealType,
    Expression<String>? inputMethod,
    Expression<String>? originalUserInput,
    Expression<String>? confirmedFoodName,
    Expression<String>? profileId,
    Expression<String>? sourceType,
    Expression<String>? brandedVsGeneric,
    Expression<String>? matchedBrandName,
    Expression<String>? sourceDetailType,
    Expression<String>? sourceUrl,
    Expression<String>? exactness,
    Expression<String>? portionLabel,
    Expression<double>? portionGramsEstimate,
    Expression<int>? healthyEatingScore,
    Expression<int>? diabetesControlScore,
    Expression<String>? explanation,
    Expression<String>? alternativeSuggestion,
    Expression<double>? confidence,
    Expression<String>? nutritionSignalsJson,
    Expression<String>? tagsJson,
    Expression<String>? factorBreakdownJson,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (mealType != null) 'meal_type': mealType,
      if (inputMethod != null) 'input_method': inputMethod,
      if (originalUserInput != null) 'original_user_input': originalUserInput,
      if (confirmedFoodName != null) 'confirmed_food_name': confirmedFoodName,
      if (profileId != null) 'profile_id': profileId,
      if (sourceType != null) 'source_type': sourceType,
      if (brandedVsGeneric != null) 'branded_vs_generic': brandedVsGeneric,
      if (matchedBrandName != null) 'matched_brand_name': matchedBrandName,
      if (sourceDetailType != null) 'source_detail_type': sourceDetailType,
      if (sourceUrl != null) 'source_url': sourceUrl,
      if (exactness != null) 'exactness': exactness,
      if (portionLabel != null) 'portion_label': portionLabel,
      if (portionGramsEstimate != null)
        'portion_grams_estimate': portionGramsEstimate,
      if (healthyEatingScore != null)
        'healthy_eating_score': healthyEatingScore,
      if (diabetesControlScore != null)
        'diabetes_control_score': diabetesControlScore,
      if (explanation != null) 'explanation': explanation,
      if (alternativeSuggestion != null)
        'alternative_suggestion': alternativeSuggestion,
      if (confidence != null) 'confidence': confidence,
      if (nutritionSignalsJson != null)
        'nutrition_signals_json': nutritionSignalsJson,
      if (tagsJson != null) 'tags_json': tagsJson,
      if (factorBreakdownJson != null)
        'factor_breakdown_json': factorBreakdownJson,
    });
  }

  FoodLogEntriesCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? createdAt,
    Value<String>? mealType,
    Value<String>? inputMethod,
    Value<String>? originalUserInput,
    Value<String>? confirmedFoodName,
    Value<String>? profileId,
    Value<String>? sourceType,
    Value<String>? brandedVsGeneric,
    Value<String?>? matchedBrandName,
    Value<String?>? sourceDetailType,
    Value<String?>? sourceUrl,
    Value<String?>? exactness,
    Value<String>? portionLabel,
    Value<double>? portionGramsEstimate,
    Value<int>? healthyEatingScore,
    Value<int>? diabetesControlScore,
    Value<String>? explanation,
    Value<String?>? alternativeSuggestion,
    Value<double>? confidence,
    Value<String>? nutritionSignalsJson,
    Value<String>? tagsJson,
    Value<String>? factorBreakdownJson,
  }) {
    return FoodLogEntriesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      mealType: mealType ?? this.mealType,
      inputMethod: inputMethod ?? this.inputMethod,
      originalUserInput: originalUserInput ?? this.originalUserInput,
      confirmedFoodName: confirmedFoodName ?? this.confirmedFoodName,
      profileId: profileId ?? this.profileId,
      sourceType: sourceType ?? this.sourceType,
      brandedVsGeneric: brandedVsGeneric ?? this.brandedVsGeneric,
      matchedBrandName: matchedBrandName ?? this.matchedBrandName,
      sourceDetailType: sourceDetailType ?? this.sourceDetailType,
      sourceUrl: sourceUrl ?? this.sourceUrl,
      exactness: exactness ?? this.exactness,
      portionLabel: portionLabel ?? this.portionLabel,
      portionGramsEstimate: portionGramsEstimate ?? this.portionGramsEstimate,
      healthyEatingScore: healthyEatingScore ?? this.healthyEatingScore,
      diabetesControlScore: diabetesControlScore ?? this.diabetesControlScore,
      explanation: explanation ?? this.explanation,
      alternativeSuggestion:
          alternativeSuggestion ?? this.alternativeSuggestion,
      confidence: confidence ?? this.confidence,
      nutritionSignalsJson: nutritionSignalsJson ?? this.nutritionSignalsJson,
      tagsJson: tagsJson ?? this.tagsJson,
      factorBreakdownJson: factorBreakdownJson ?? this.factorBreakdownJson,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (mealType.present) {
      map['meal_type'] = Variable<String>(mealType.value);
    }
    if (inputMethod.present) {
      map['input_method'] = Variable<String>(inputMethod.value);
    }
    if (originalUserInput.present) {
      map['original_user_input'] = Variable<String>(originalUserInput.value);
    }
    if (confirmedFoodName.present) {
      map['confirmed_food_name'] = Variable<String>(confirmedFoodName.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (sourceType.present) {
      map['source_type'] = Variable<String>(sourceType.value);
    }
    if (brandedVsGeneric.present) {
      map['branded_vs_generic'] = Variable<String>(brandedVsGeneric.value);
    }
    if (matchedBrandName.present) {
      map['matched_brand_name'] = Variable<String>(matchedBrandName.value);
    }
    if (sourceDetailType.present) {
      map['source_detail_type'] = Variable<String>(sourceDetailType.value);
    }
    if (sourceUrl.present) {
      map['source_url'] = Variable<String>(sourceUrl.value);
    }
    if (exactness.present) {
      map['exactness'] = Variable<String>(exactness.value);
    }
    if (portionLabel.present) {
      map['portion_label'] = Variable<String>(portionLabel.value);
    }
    if (portionGramsEstimate.present) {
      map['portion_grams_estimate'] = Variable<double>(
        portionGramsEstimate.value,
      );
    }
    if (healthyEatingScore.present) {
      map['healthy_eating_score'] = Variable<int>(healthyEatingScore.value);
    }
    if (diabetesControlScore.present) {
      map['diabetes_control_score'] = Variable<int>(diabetesControlScore.value);
    }
    if (explanation.present) {
      map['explanation'] = Variable<String>(explanation.value);
    }
    if (alternativeSuggestion.present) {
      map['alternative_suggestion'] = Variable<String>(
        alternativeSuggestion.value,
      );
    }
    if (confidence.present) {
      map['confidence'] = Variable<double>(confidence.value);
    }
    if (nutritionSignalsJson.present) {
      map['nutrition_signals_json'] = Variable<String>(
        nutritionSignalsJson.value,
      );
    }
    if (tagsJson.present) {
      map['tags_json'] = Variable<String>(tagsJson.value);
    }
    if (factorBreakdownJson.present) {
      map['factor_breakdown_json'] = Variable<String>(
        factorBreakdownJson.value,
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FoodLogEntriesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('mealType: $mealType, ')
          ..write('inputMethod: $inputMethod, ')
          ..write('originalUserInput: $originalUserInput, ')
          ..write('confirmedFoodName: $confirmedFoodName, ')
          ..write('profileId: $profileId, ')
          ..write('sourceType: $sourceType, ')
          ..write('brandedVsGeneric: $brandedVsGeneric, ')
          ..write('matchedBrandName: $matchedBrandName, ')
          ..write('sourceDetailType: $sourceDetailType, ')
          ..write('sourceUrl: $sourceUrl, ')
          ..write('exactness: $exactness, ')
          ..write('portionLabel: $portionLabel, ')
          ..write('portionGramsEstimate: $portionGramsEstimate, ')
          ..write('healthyEatingScore: $healthyEatingScore, ')
          ..write('diabetesControlScore: $diabetesControlScore, ')
          ..write('explanation: $explanation, ')
          ..write('alternativeSuggestion: $alternativeSuggestion, ')
          ..write('confidence: $confidence, ')
          ..write('nutritionSignalsJson: $nutritionSignalsJson, ')
          ..write('tagsJson: $tagsJson, ')
          ..write('factorBreakdownJson: $factorBreakdownJson')
          ..write(')'))
        .toString();
  }
}

class $DailySummariesTable extends DailySummaries
    with TableInfo<$DailySummariesTable, DailySummary> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailySummariesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dateKeyMeta = const VerificationMeta(
    'dateKey',
  );
  @override
  late final GeneratedColumn<String> dateKey = GeneratedColumn<String>(
    'date_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _averageHealthyEatingScoreMeta =
      const VerificationMeta('averageHealthyEatingScore');
  @override
  late final GeneratedColumn<int> averageHealthyEatingScore =
      GeneratedColumn<int>(
        'average_healthy_eating_score',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _averageDiabetesControlScoreMeta =
      const VerificationMeta('averageDiabetesControlScore');
  @override
  late final GeneratedColumn<int> averageDiabetesControlScore =
      GeneratedColumn<int>(
        'average_diabetes_control_score',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _totalFoodsLoggedMeta = const VerificationMeta(
    'totalFoodsLogged',
  );
  @override
  late final GeneratedColumn<int> totalFoodsLogged = GeneratedColumn<int>(
    'total_foods_logged',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryRatingsJsonMeta =
      const VerificationMeta('categoryRatingsJson');
  @override
  late final GeneratedColumn<String> categoryRatingsJson =
      GeneratedColumn<String>(
        'category_ratings_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    dateKey,
    averageHealthyEatingScore,
    averageDiabetesControlScore,
    totalFoodsLogged,
    categoryRatingsJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_summaries';
  @override
  VerificationContext validateIntegrity(
    Insertable<DailySummary> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('date_key')) {
      context.handle(
        _dateKeyMeta,
        dateKey.isAcceptableOrUnknown(data['date_key']!, _dateKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_dateKeyMeta);
    }
    if (data.containsKey('average_healthy_eating_score')) {
      context.handle(
        _averageHealthyEatingScoreMeta,
        averageHealthyEatingScore.isAcceptableOrUnknown(
          data['average_healthy_eating_score']!,
          _averageHealthyEatingScoreMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_averageHealthyEatingScoreMeta);
    }
    if (data.containsKey('average_diabetes_control_score')) {
      context.handle(
        _averageDiabetesControlScoreMeta,
        averageDiabetesControlScore.isAcceptableOrUnknown(
          data['average_diabetes_control_score']!,
          _averageDiabetesControlScoreMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_averageDiabetesControlScoreMeta);
    }
    if (data.containsKey('total_foods_logged')) {
      context.handle(
        _totalFoodsLoggedMeta,
        totalFoodsLogged.isAcceptableOrUnknown(
          data['total_foods_logged']!,
          _totalFoodsLoggedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalFoodsLoggedMeta);
    }
    if (data.containsKey('category_ratings_json')) {
      context.handle(
        _categoryRatingsJsonMeta,
        categoryRatingsJson.isAcceptableOrUnknown(
          data['category_ratings_json']!,
          _categoryRatingsJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_categoryRatingsJsonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {dateKey};
  @override
  DailySummary map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailySummary(
      dateKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date_key'],
      )!,
      averageHealthyEatingScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}average_healthy_eating_score'],
      )!,
      averageDiabetesControlScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}average_diabetes_control_score'],
      )!,
      totalFoodsLogged: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_foods_logged'],
      )!,
      categoryRatingsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_ratings_json'],
      )!,
    );
  }

  @override
  $DailySummariesTable createAlias(String alias) {
    return $DailySummariesTable(attachedDatabase, alias);
  }
}

class DailySummary extends DataClass implements Insertable<DailySummary> {
  final String dateKey;
  final int averageHealthyEatingScore;
  final int averageDiabetesControlScore;
  final int totalFoodsLogged;
  final String categoryRatingsJson;
  const DailySummary({
    required this.dateKey,
    required this.averageHealthyEatingScore,
    required this.averageDiabetesControlScore,
    required this.totalFoodsLogged,
    required this.categoryRatingsJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['date_key'] = Variable<String>(dateKey);
    map['average_healthy_eating_score'] = Variable<int>(
      averageHealthyEatingScore,
    );
    map['average_diabetes_control_score'] = Variable<int>(
      averageDiabetesControlScore,
    );
    map['total_foods_logged'] = Variable<int>(totalFoodsLogged);
    map['category_ratings_json'] = Variable<String>(categoryRatingsJson);
    return map;
  }

  DailySummariesCompanion toCompanion(bool nullToAbsent) {
    return DailySummariesCompanion(
      dateKey: Value(dateKey),
      averageHealthyEatingScore: Value(averageHealthyEatingScore),
      averageDiabetesControlScore: Value(averageDiabetesControlScore),
      totalFoodsLogged: Value(totalFoodsLogged),
      categoryRatingsJson: Value(categoryRatingsJson),
    );
  }

  factory DailySummary.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailySummary(
      dateKey: serializer.fromJson<String>(json['dateKey']),
      averageHealthyEatingScore: serializer.fromJson<int>(
        json['averageHealthyEatingScore'],
      ),
      averageDiabetesControlScore: serializer.fromJson<int>(
        json['averageDiabetesControlScore'],
      ),
      totalFoodsLogged: serializer.fromJson<int>(json['totalFoodsLogged']),
      categoryRatingsJson: serializer.fromJson<String>(
        json['categoryRatingsJson'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'dateKey': serializer.toJson<String>(dateKey),
      'averageHealthyEatingScore': serializer.toJson<int>(
        averageHealthyEatingScore,
      ),
      'averageDiabetesControlScore': serializer.toJson<int>(
        averageDiabetesControlScore,
      ),
      'totalFoodsLogged': serializer.toJson<int>(totalFoodsLogged),
      'categoryRatingsJson': serializer.toJson<String>(categoryRatingsJson),
    };
  }

  DailySummary copyWith({
    String? dateKey,
    int? averageHealthyEatingScore,
    int? averageDiabetesControlScore,
    int? totalFoodsLogged,
    String? categoryRatingsJson,
  }) => DailySummary(
    dateKey: dateKey ?? this.dateKey,
    averageHealthyEatingScore:
        averageHealthyEatingScore ?? this.averageHealthyEatingScore,
    averageDiabetesControlScore:
        averageDiabetesControlScore ?? this.averageDiabetesControlScore,
    totalFoodsLogged: totalFoodsLogged ?? this.totalFoodsLogged,
    categoryRatingsJson: categoryRatingsJson ?? this.categoryRatingsJson,
  );
  DailySummary copyWithCompanion(DailySummariesCompanion data) {
    return DailySummary(
      dateKey: data.dateKey.present ? data.dateKey.value : this.dateKey,
      averageHealthyEatingScore: data.averageHealthyEatingScore.present
          ? data.averageHealthyEatingScore.value
          : this.averageHealthyEatingScore,
      averageDiabetesControlScore: data.averageDiabetesControlScore.present
          ? data.averageDiabetesControlScore.value
          : this.averageDiabetesControlScore,
      totalFoodsLogged: data.totalFoodsLogged.present
          ? data.totalFoodsLogged.value
          : this.totalFoodsLogged,
      categoryRatingsJson: data.categoryRatingsJson.present
          ? data.categoryRatingsJson.value
          : this.categoryRatingsJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailySummary(')
          ..write('dateKey: $dateKey, ')
          ..write('averageHealthyEatingScore: $averageHealthyEatingScore, ')
          ..write('averageDiabetesControlScore: $averageDiabetesControlScore, ')
          ..write('totalFoodsLogged: $totalFoodsLogged, ')
          ..write('categoryRatingsJson: $categoryRatingsJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    dateKey,
    averageHealthyEatingScore,
    averageDiabetesControlScore,
    totalFoodsLogged,
    categoryRatingsJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailySummary &&
          other.dateKey == this.dateKey &&
          other.averageHealthyEatingScore == this.averageHealthyEatingScore &&
          other.averageDiabetesControlScore ==
              this.averageDiabetesControlScore &&
          other.totalFoodsLogged == this.totalFoodsLogged &&
          other.categoryRatingsJson == this.categoryRatingsJson);
}

class DailySummariesCompanion extends UpdateCompanion<DailySummary> {
  final Value<String> dateKey;
  final Value<int> averageHealthyEatingScore;
  final Value<int> averageDiabetesControlScore;
  final Value<int> totalFoodsLogged;
  final Value<String> categoryRatingsJson;
  final Value<int> rowid;
  const DailySummariesCompanion({
    this.dateKey = const Value.absent(),
    this.averageHealthyEatingScore = const Value.absent(),
    this.averageDiabetesControlScore = const Value.absent(),
    this.totalFoodsLogged = const Value.absent(),
    this.categoryRatingsJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DailySummariesCompanion.insert({
    required String dateKey,
    required int averageHealthyEatingScore,
    required int averageDiabetesControlScore,
    required int totalFoodsLogged,
    required String categoryRatingsJson,
    this.rowid = const Value.absent(),
  }) : dateKey = Value(dateKey),
       averageHealthyEatingScore = Value(averageHealthyEatingScore),
       averageDiabetesControlScore = Value(averageDiabetesControlScore),
       totalFoodsLogged = Value(totalFoodsLogged),
       categoryRatingsJson = Value(categoryRatingsJson);
  static Insertable<DailySummary> custom({
    Expression<String>? dateKey,
    Expression<int>? averageHealthyEatingScore,
    Expression<int>? averageDiabetesControlScore,
    Expression<int>? totalFoodsLogged,
    Expression<String>? categoryRatingsJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (dateKey != null) 'date_key': dateKey,
      if (averageHealthyEatingScore != null)
        'average_healthy_eating_score': averageHealthyEatingScore,
      if (averageDiabetesControlScore != null)
        'average_diabetes_control_score': averageDiabetesControlScore,
      if (totalFoodsLogged != null) 'total_foods_logged': totalFoodsLogged,
      if (categoryRatingsJson != null)
        'category_ratings_json': categoryRatingsJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DailySummariesCompanion copyWith({
    Value<String>? dateKey,
    Value<int>? averageHealthyEatingScore,
    Value<int>? averageDiabetesControlScore,
    Value<int>? totalFoodsLogged,
    Value<String>? categoryRatingsJson,
    Value<int>? rowid,
  }) {
    return DailySummariesCompanion(
      dateKey: dateKey ?? this.dateKey,
      averageHealthyEatingScore:
          averageHealthyEatingScore ?? this.averageHealthyEatingScore,
      averageDiabetesControlScore:
          averageDiabetesControlScore ?? this.averageDiabetesControlScore,
      totalFoodsLogged: totalFoodsLogged ?? this.totalFoodsLogged,
      categoryRatingsJson: categoryRatingsJson ?? this.categoryRatingsJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (dateKey.present) {
      map['date_key'] = Variable<String>(dateKey.value);
    }
    if (averageHealthyEatingScore.present) {
      map['average_healthy_eating_score'] = Variable<int>(
        averageHealthyEatingScore.value,
      );
    }
    if (averageDiabetesControlScore.present) {
      map['average_diabetes_control_score'] = Variable<int>(
        averageDiabetesControlScore.value,
      );
    }
    if (totalFoodsLogged.present) {
      map['total_foods_logged'] = Variable<int>(totalFoodsLogged.value);
    }
    if (categoryRatingsJson.present) {
      map['category_ratings_json'] = Variable<String>(
        categoryRatingsJson.value,
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailySummariesCompanion(')
          ..write('dateKey: $dateKey, ')
          ..write('averageHealthyEatingScore: $averageHealthyEatingScore, ')
          ..write('averageDiabetesControlScore: $averageDiabetesControlScore, ')
          ..write('totalFoodsLogged: $totalFoodsLogged, ')
          ..write('categoryRatingsJson: $categoryRatingsJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CachedCandidatesTable extends CachedCandidates
    with TableInfo<$CachedCandidatesTable, CachedCandidate> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedCandidatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _cacheKeyMeta = const VerificationMeta(
    'cacheKey',
  );
  @override
  late final GeneratedColumn<String> cacheKey = GeneratedColumn<String>(
    'cache_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [cacheKey, payloadJson, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_candidates';
  @override
  VerificationContext validateIntegrity(
    Insertable<CachedCandidate> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('cache_key')) {
      context.handle(
        _cacheKeyMeta,
        cacheKey.isAcceptableOrUnknown(data['cache_key']!, _cacheKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_cacheKeyMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {cacheKey};
  @override
  CachedCandidate map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedCandidate(
      cacheKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cache_key'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $CachedCandidatesTable createAlias(String alias) {
    return $CachedCandidatesTable(attachedDatabase, alias);
  }
}

class CachedCandidate extends DataClass implements Insertable<CachedCandidate> {
  final String cacheKey;
  final String payloadJson;
  final DateTime createdAt;
  const CachedCandidate({
    required this.cacheKey,
    required this.payloadJson,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['cache_key'] = Variable<String>(cacheKey);
    map['payload_json'] = Variable<String>(payloadJson);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  CachedCandidatesCompanion toCompanion(bool nullToAbsent) {
    return CachedCandidatesCompanion(
      cacheKey: Value(cacheKey),
      payloadJson: Value(payloadJson),
      createdAt: Value(createdAt),
    );
  }

  factory CachedCandidate.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedCandidate(
      cacheKey: serializer.fromJson<String>(json['cacheKey']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'cacheKey': serializer.toJson<String>(cacheKey),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  CachedCandidate copyWith({
    String? cacheKey,
    String? payloadJson,
    DateTime? createdAt,
  }) => CachedCandidate(
    cacheKey: cacheKey ?? this.cacheKey,
    payloadJson: payloadJson ?? this.payloadJson,
    createdAt: createdAt ?? this.createdAt,
  );
  CachedCandidate copyWithCompanion(CachedCandidatesCompanion data) {
    return CachedCandidate(
      cacheKey: data.cacheKey.present ? data.cacheKey.value : this.cacheKey,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedCandidate(')
          ..write('cacheKey: $cacheKey, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(cacheKey, payloadJson, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedCandidate &&
          other.cacheKey == this.cacheKey &&
          other.payloadJson == this.payloadJson &&
          other.createdAt == this.createdAt);
}

class CachedCandidatesCompanion extends UpdateCompanion<CachedCandidate> {
  final Value<String> cacheKey;
  final Value<String> payloadJson;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const CachedCandidatesCompanion({
    this.cacheKey = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedCandidatesCompanion.insert({
    required String cacheKey,
    required String payloadJson,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : cacheKey = Value(cacheKey),
       payloadJson = Value(payloadJson),
       createdAt = Value(createdAt);
  static Insertable<CachedCandidate> custom({
    Expression<String>? cacheKey,
    Expression<String>? payloadJson,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (cacheKey != null) 'cache_key': cacheKey,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedCandidatesCompanion copyWith({
    Value<String>? cacheKey,
    Value<String>? payloadJson,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return CachedCandidatesCompanion(
      cacheKey: cacheKey ?? this.cacheKey,
      payloadJson: payloadJson ?? this.payloadJson,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (cacheKey.present) {
      map['cache_key'] = Variable<String>(cacheKey.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedCandidatesCompanion(')
          ..write('cacheKey: $cacheKey, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $FoodLogEntriesTable foodLogEntries = $FoodLogEntriesTable(this);
  late final $DailySummariesTable dailySummaries = $DailySummariesTable(this);
  late final $CachedCandidatesTable cachedCandidates = $CachedCandidatesTable(
    this,
  );
  late final FoodLogDao foodLogDao = FoodLogDao(this as AppDatabase);
  late final DailySummaryDao dailySummaryDao = DailySummaryDao(
    this as AppDatabase,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    foodLogEntries,
    dailySummaries,
    cachedCandidates,
  ];
}

typedef $$FoodLogEntriesTableCreateCompanionBuilder =
    FoodLogEntriesCompanion Function({
      Value<int> id,
      required DateTime createdAt,
      required String mealType,
      required String inputMethod,
      required String originalUserInput,
      required String confirmedFoodName,
      required String profileId,
      Value<String> sourceType,
      Value<String> brandedVsGeneric,
      Value<String?> matchedBrandName,
      Value<String?> sourceDetailType,
      Value<String?> sourceUrl,
      Value<String?> exactness,
      required String portionLabel,
      required double portionGramsEstimate,
      required int healthyEatingScore,
      required int diabetesControlScore,
      required String explanation,
      Value<String?> alternativeSuggestion,
      required double confidence,
      required String nutritionSignalsJson,
      required String tagsJson,
      required String factorBreakdownJson,
    });
typedef $$FoodLogEntriesTableUpdateCompanionBuilder =
    FoodLogEntriesCompanion Function({
      Value<int> id,
      Value<DateTime> createdAt,
      Value<String> mealType,
      Value<String> inputMethod,
      Value<String> originalUserInput,
      Value<String> confirmedFoodName,
      Value<String> profileId,
      Value<String> sourceType,
      Value<String> brandedVsGeneric,
      Value<String?> matchedBrandName,
      Value<String?> sourceDetailType,
      Value<String?> sourceUrl,
      Value<String?> exactness,
      Value<String> portionLabel,
      Value<double> portionGramsEstimate,
      Value<int> healthyEatingScore,
      Value<int> diabetesControlScore,
      Value<String> explanation,
      Value<String?> alternativeSuggestion,
      Value<double> confidence,
      Value<String> nutritionSignalsJson,
      Value<String> tagsJson,
      Value<String> factorBreakdownJson,
    });

class $$FoodLogEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $FoodLogEntriesTable> {
  $$FoodLogEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mealType => $composableBuilder(
    column: $table.mealType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get inputMethod => $composableBuilder(
    column: $table.inputMethod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get originalUserInput => $composableBuilder(
    column: $table.originalUserInput,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get confirmedFoodName => $composableBuilder(
    column: $table.confirmedFoodName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get profileId => $composableBuilder(
    column: $table.profileId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get brandedVsGeneric => $composableBuilder(
    column: $table.brandedVsGeneric,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get matchedBrandName => $composableBuilder(
    column: $table.matchedBrandName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceDetailType => $composableBuilder(
    column: $table.sourceDetailType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceUrl => $composableBuilder(
    column: $table.sourceUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get exactness => $composableBuilder(
    column: $table.exactness,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get portionLabel => $composableBuilder(
    column: $table.portionLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get portionGramsEstimate => $composableBuilder(
    column: $table.portionGramsEstimate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get healthyEatingScore => $composableBuilder(
    column: $table.healthyEatingScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diabetesControlScore => $composableBuilder(
    column: $table.diabetesControlScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get explanation => $composableBuilder(
    column: $table.explanation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get alternativeSuggestion => $composableBuilder(
    column: $table.alternativeSuggestion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nutritionSignalsJson => $composableBuilder(
    column: $table.nutritionSignalsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tagsJson => $composableBuilder(
    column: $table.tagsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get factorBreakdownJson => $composableBuilder(
    column: $table.factorBreakdownJson,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FoodLogEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $FoodLogEntriesTable> {
  $$FoodLogEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mealType => $composableBuilder(
    column: $table.mealType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get inputMethod => $composableBuilder(
    column: $table.inputMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get originalUserInput => $composableBuilder(
    column: $table.originalUserInput,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get confirmedFoodName => $composableBuilder(
    column: $table.confirmedFoodName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get profileId => $composableBuilder(
    column: $table.profileId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get brandedVsGeneric => $composableBuilder(
    column: $table.brandedVsGeneric,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get matchedBrandName => $composableBuilder(
    column: $table.matchedBrandName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceDetailType => $composableBuilder(
    column: $table.sourceDetailType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceUrl => $composableBuilder(
    column: $table.sourceUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get exactness => $composableBuilder(
    column: $table.exactness,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get portionLabel => $composableBuilder(
    column: $table.portionLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get portionGramsEstimate => $composableBuilder(
    column: $table.portionGramsEstimate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get healthyEatingScore => $composableBuilder(
    column: $table.healthyEatingScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diabetesControlScore => $composableBuilder(
    column: $table.diabetesControlScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get explanation => $composableBuilder(
    column: $table.explanation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get alternativeSuggestion => $composableBuilder(
    column: $table.alternativeSuggestion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nutritionSignalsJson => $composableBuilder(
    column: $table.nutritionSignalsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tagsJson => $composableBuilder(
    column: $table.tagsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get factorBreakdownJson => $composableBuilder(
    column: $table.factorBreakdownJson,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FoodLogEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FoodLogEntriesTable> {
  $$FoodLogEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get mealType =>
      $composableBuilder(column: $table.mealType, builder: (column) => column);

  GeneratedColumn<String> get inputMethod => $composableBuilder(
    column: $table.inputMethod,
    builder: (column) => column,
  );

  GeneratedColumn<String> get originalUserInput => $composableBuilder(
    column: $table.originalUserInput,
    builder: (column) => column,
  );

  GeneratedColumn<String> get confirmedFoodName => $composableBuilder(
    column: $table.confirmedFoodName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get profileId =>
      $composableBuilder(column: $table.profileId, builder: (column) => column);

  GeneratedColumn<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get brandedVsGeneric => $composableBuilder(
    column: $table.brandedVsGeneric,
    builder: (column) => column,
  );

  GeneratedColumn<String> get matchedBrandName => $composableBuilder(
    column: $table.matchedBrandName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceDetailType => $composableBuilder(
    column: $table.sourceDetailType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceUrl =>
      $composableBuilder(column: $table.sourceUrl, builder: (column) => column);

  GeneratedColumn<String> get exactness =>
      $composableBuilder(column: $table.exactness, builder: (column) => column);

  GeneratedColumn<String> get portionLabel => $composableBuilder(
    column: $table.portionLabel,
    builder: (column) => column,
  );

  GeneratedColumn<double> get portionGramsEstimate => $composableBuilder(
    column: $table.portionGramsEstimate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get healthyEatingScore => $composableBuilder(
    column: $table.healthyEatingScore,
    builder: (column) => column,
  );

  GeneratedColumn<int> get diabetesControlScore => $composableBuilder(
    column: $table.diabetesControlScore,
    builder: (column) => column,
  );

  GeneratedColumn<String> get explanation => $composableBuilder(
    column: $table.explanation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get alternativeSuggestion => $composableBuilder(
    column: $table.alternativeSuggestion,
    builder: (column) => column,
  );

  GeneratedColumn<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nutritionSignalsJson => $composableBuilder(
    column: $table.nutritionSignalsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tagsJson =>
      $composableBuilder(column: $table.tagsJson, builder: (column) => column);

  GeneratedColumn<String> get factorBreakdownJson => $composableBuilder(
    column: $table.factorBreakdownJson,
    builder: (column) => column,
  );
}

class $$FoodLogEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FoodLogEntriesTable,
          FoodLogEntry,
          $$FoodLogEntriesTableFilterComposer,
          $$FoodLogEntriesTableOrderingComposer,
          $$FoodLogEntriesTableAnnotationComposer,
          $$FoodLogEntriesTableCreateCompanionBuilder,
          $$FoodLogEntriesTableUpdateCompanionBuilder,
          (
            FoodLogEntry,
            BaseReferences<_$AppDatabase, $FoodLogEntriesTable, FoodLogEntry>,
          ),
          FoodLogEntry,
          PrefetchHooks Function()
        > {
  $$FoodLogEntriesTableTableManager(
    _$AppDatabase db,
    $FoodLogEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FoodLogEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FoodLogEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FoodLogEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<String> mealType = const Value.absent(),
                Value<String> inputMethod = const Value.absent(),
                Value<String> originalUserInput = const Value.absent(),
                Value<String> confirmedFoodName = const Value.absent(),
                Value<String> profileId = const Value.absent(),
                Value<String> sourceType = const Value.absent(),
                Value<String> brandedVsGeneric = const Value.absent(),
                Value<String?> matchedBrandName = const Value.absent(),
                Value<String?> sourceDetailType = const Value.absent(),
                Value<String?> sourceUrl = const Value.absent(),
                Value<String?> exactness = const Value.absent(),
                Value<String> portionLabel = const Value.absent(),
                Value<double> portionGramsEstimate = const Value.absent(),
                Value<int> healthyEatingScore = const Value.absent(),
                Value<int> diabetesControlScore = const Value.absent(),
                Value<String> explanation = const Value.absent(),
                Value<String?> alternativeSuggestion = const Value.absent(),
                Value<double> confidence = const Value.absent(),
                Value<String> nutritionSignalsJson = const Value.absent(),
                Value<String> tagsJson = const Value.absent(),
                Value<String> factorBreakdownJson = const Value.absent(),
              }) => FoodLogEntriesCompanion(
                id: id,
                createdAt: createdAt,
                mealType: mealType,
                inputMethod: inputMethod,
                originalUserInput: originalUserInput,
                confirmedFoodName: confirmedFoodName,
                profileId: profileId,
                sourceType: sourceType,
                brandedVsGeneric: brandedVsGeneric,
                matchedBrandName: matchedBrandName,
                sourceDetailType: sourceDetailType,
                sourceUrl: sourceUrl,
                exactness: exactness,
                portionLabel: portionLabel,
                portionGramsEstimate: portionGramsEstimate,
                healthyEatingScore: healthyEatingScore,
                diabetesControlScore: diabetesControlScore,
                explanation: explanation,
                alternativeSuggestion: alternativeSuggestion,
                confidence: confidence,
                nutritionSignalsJson: nutritionSignalsJson,
                tagsJson: tagsJson,
                factorBreakdownJson: factorBreakdownJson,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime createdAt,
                required String mealType,
                required String inputMethod,
                required String originalUserInput,
                required String confirmedFoodName,
                required String profileId,
                Value<String> sourceType = const Value.absent(),
                Value<String> brandedVsGeneric = const Value.absent(),
                Value<String?> matchedBrandName = const Value.absent(),
                Value<String?> sourceDetailType = const Value.absent(),
                Value<String?> sourceUrl = const Value.absent(),
                Value<String?> exactness = const Value.absent(),
                required String portionLabel,
                required double portionGramsEstimate,
                required int healthyEatingScore,
                required int diabetesControlScore,
                required String explanation,
                Value<String?> alternativeSuggestion = const Value.absent(),
                required double confidence,
                required String nutritionSignalsJson,
                required String tagsJson,
                required String factorBreakdownJson,
              }) => FoodLogEntriesCompanion.insert(
                id: id,
                createdAt: createdAt,
                mealType: mealType,
                inputMethod: inputMethod,
                originalUserInput: originalUserInput,
                confirmedFoodName: confirmedFoodName,
                profileId: profileId,
                sourceType: sourceType,
                brandedVsGeneric: brandedVsGeneric,
                matchedBrandName: matchedBrandName,
                sourceDetailType: sourceDetailType,
                sourceUrl: sourceUrl,
                exactness: exactness,
                portionLabel: portionLabel,
                portionGramsEstimate: portionGramsEstimate,
                healthyEatingScore: healthyEatingScore,
                diabetesControlScore: diabetesControlScore,
                explanation: explanation,
                alternativeSuggestion: alternativeSuggestion,
                confidence: confidence,
                nutritionSignalsJson: nutritionSignalsJson,
                tagsJson: tagsJson,
                factorBreakdownJson: factorBreakdownJson,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FoodLogEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FoodLogEntriesTable,
      FoodLogEntry,
      $$FoodLogEntriesTableFilterComposer,
      $$FoodLogEntriesTableOrderingComposer,
      $$FoodLogEntriesTableAnnotationComposer,
      $$FoodLogEntriesTableCreateCompanionBuilder,
      $$FoodLogEntriesTableUpdateCompanionBuilder,
      (
        FoodLogEntry,
        BaseReferences<_$AppDatabase, $FoodLogEntriesTable, FoodLogEntry>,
      ),
      FoodLogEntry,
      PrefetchHooks Function()
    >;
typedef $$DailySummariesTableCreateCompanionBuilder =
    DailySummariesCompanion Function({
      required String dateKey,
      required int averageHealthyEatingScore,
      required int averageDiabetesControlScore,
      required int totalFoodsLogged,
      required String categoryRatingsJson,
      Value<int> rowid,
    });
typedef $$DailySummariesTableUpdateCompanionBuilder =
    DailySummariesCompanion Function({
      Value<String> dateKey,
      Value<int> averageHealthyEatingScore,
      Value<int> averageDiabetesControlScore,
      Value<int> totalFoodsLogged,
      Value<String> categoryRatingsJson,
      Value<int> rowid,
    });

class $$DailySummariesTableFilterComposer
    extends Composer<_$AppDatabase, $DailySummariesTable> {
  $$DailySummariesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get dateKey => $composableBuilder(
    column: $table.dateKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get averageHealthyEatingScore => $composableBuilder(
    column: $table.averageHealthyEatingScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get averageDiabetesControlScore => $composableBuilder(
    column: $table.averageDiabetesControlScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalFoodsLogged => $composableBuilder(
    column: $table.totalFoodsLogged,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get categoryRatingsJson => $composableBuilder(
    column: $table.categoryRatingsJson,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DailySummariesTableOrderingComposer
    extends Composer<_$AppDatabase, $DailySummariesTable> {
  $$DailySummariesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get dateKey => $composableBuilder(
    column: $table.dateKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get averageHealthyEatingScore => $composableBuilder(
    column: $table.averageHealthyEatingScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get averageDiabetesControlScore => $composableBuilder(
    column: $table.averageDiabetesControlScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalFoodsLogged => $composableBuilder(
    column: $table.totalFoodsLogged,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get categoryRatingsJson => $composableBuilder(
    column: $table.categoryRatingsJson,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DailySummariesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailySummariesTable> {
  $$DailySummariesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get dateKey =>
      $composableBuilder(column: $table.dateKey, builder: (column) => column);

  GeneratedColumn<int> get averageHealthyEatingScore => $composableBuilder(
    column: $table.averageHealthyEatingScore,
    builder: (column) => column,
  );

  GeneratedColumn<int> get averageDiabetesControlScore => $composableBuilder(
    column: $table.averageDiabetesControlScore,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalFoodsLogged => $composableBuilder(
    column: $table.totalFoodsLogged,
    builder: (column) => column,
  );

  GeneratedColumn<String> get categoryRatingsJson => $composableBuilder(
    column: $table.categoryRatingsJson,
    builder: (column) => column,
  );
}

class $$DailySummariesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DailySummariesTable,
          DailySummary,
          $$DailySummariesTableFilterComposer,
          $$DailySummariesTableOrderingComposer,
          $$DailySummariesTableAnnotationComposer,
          $$DailySummariesTableCreateCompanionBuilder,
          $$DailySummariesTableUpdateCompanionBuilder,
          (
            DailySummary,
            BaseReferences<_$AppDatabase, $DailySummariesTable, DailySummary>,
          ),
          DailySummary,
          PrefetchHooks Function()
        > {
  $$DailySummariesTableTableManager(
    _$AppDatabase db,
    $DailySummariesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailySummariesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailySummariesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailySummariesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> dateKey = const Value.absent(),
                Value<int> averageHealthyEatingScore = const Value.absent(),
                Value<int> averageDiabetesControlScore = const Value.absent(),
                Value<int> totalFoodsLogged = const Value.absent(),
                Value<String> categoryRatingsJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DailySummariesCompanion(
                dateKey: dateKey,
                averageHealthyEatingScore: averageHealthyEatingScore,
                averageDiabetesControlScore: averageDiabetesControlScore,
                totalFoodsLogged: totalFoodsLogged,
                categoryRatingsJson: categoryRatingsJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String dateKey,
                required int averageHealthyEatingScore,
                required int averageDiabetesControlScore,
                required int totalFoodsLogged,
                required String categoryRatingsJson,
                Value<int> rowid = const Value.absent(),
              }) => DailySummariesCompanion.insert(
                dateKey: dateKey,
                averageHealthyEatingScore: averageHealthyEatingScore,
                averageDiabetesControlScore: averageDiabetesControlScore,
                totalFoodsLogged: totalFoodsLogged,
                categoryRatingsJson: categoryRatingsJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DailySummariesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DailySummariesTable,
      DailySummary,
      $$DailySummariesTableFilterComposer,
      $$DailySummariesTableOrderingComposer,
      $$DailySummariesTableAnnotationComposer,
      $$DailySummariesTableCreateCompanionBuilder,
      $$DailySummariesTableUpdateCompanionBuilder,
      (
        DailySummary,
        BaseReferences<_$AppDatabase, $DailySummariesTable, DailySummary>,
      ),
      DailySummary,
      PrefetchHooks Function()
    >;
typedef $$CachedCandidatesTableCreateCompanionBuilder =
    CachedCandidatesCompanion Function({
      required String cacheKey,
      required String payloadJson,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$CachedCandidatesTableUpdateCompanionBuilder =
    CachedCandidatesCompanion Function({
      Value<String> cacheKey,
      Value<String> payloadJson,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$CachedCandidatesTableFilterComposer
    extends Composer<_$AppDatabase, $CachedCandidatesTable> {
  $$CachedCandidatesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get cacheKey => $composableBuilder(
    column: $table.cacheKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CachedCandidatesTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedCandidatesTable> {
  $$CachedCandidatesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get cacheKey => $composableBuilder(
    column: $table.cacheKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CachedCandidatesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedCandidatesTable> {
  $$CachedCandidatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get cacheKey =>
      $composableBuilder(column: $table.cacheKey, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$CachedCandidatesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CachedCandidatesTable,
          CachedCandidate,
          $$CachedCandidatesTableFilterComposer,
          $$CachedCandidatesTableOrderingComposer,
          $$CachedCandidatesTableAnnotationComposer,
          $$CachedCandidatesTableCreateCompanionBuilder,
          $$CachedCandidatesTableUpdateCompanionBuilder,
          (
            CachedCandidate,
            BaseReferences<
              _$AppDatabase,
              $CachedCandidatesTable,
              CachedCandidate
            >,
          ),
          CachedCandidate,
          PrefetchHooks Function()
        > {
  $$CachedCandidatesTableTableManager(
    _$AppDatabase db,
    $CachedCandidatesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedCandidatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedCandidatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedCandidatesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> cacheKey = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CachedCandidatesCompanion(
                cacheKey: cacheKey,
                payloadJson: payloadJson,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String cacheKey,
                required String payloadJson,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => CachedCandidatesCompanion.insert(
                cacheKey: cacheKey,
                payloadJson: payloadJson,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CachedCandidatesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CachedCandidatesTable,
      CachedCandidate,
      $$CachedCandidatesTableFilterComposer,
      $$CachedCandidatesTableOrderingComposer,
      $$CachedCandidatesTableAnnotationComposer,
      $$CachedCandidatesTableCreateCompanionBuilder,
      $$CachedCandidatesTableUpdateCompanionBuilder,
      (
        CachedCandidate,
        BaseReferences<_$AppDatabase, $CachedCandidatesTable, CachedCandidate>,
      ),
      CachedCandidate,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$FoodLogEntriesTableTableManager get foodLogEntries =>
      $$FoodLogEntriesTableTableManager(_db, _db.foodLogEntries);
  $$DailySummariesTableTableManager get dailySummaries =>
      $$DailySummariesTableTableManager(_db, _db.dailySummaries);
  $$CachedCandidatesTableTableManager get cachedCandidates =>
      $$CachedCandidatesTableTableManager(_db, _db.cachedCandidates);
}

mixin _$FoodLogDaoMixin on DatabaseAccessor<AppDatabase> {
  $FoodLogEntriesTable get foodLogEntries => attachedDatabase.foodLogEntries;
  FoodLogDaoManager get managers => FoodLogDaoManager(this);
}

class FoodLogDaoManager {
  final _$FoodLogDaoMixin _db;
  FoodLogDaoManager(this._db);
  $$FoodLogEntriesTableTableManager get foodLogEntries =>
      $$FoodLogEntriesTableTableManager(
        _db.attachedDatabase,
        _db.foodLogEntries,
      );
}

mixin _$DailySummaryDaoMixin on DatabaseAccessor<AppDatabase> {
  $DailySummariesTable get dailySummaries => attachedDatabase.dailySummaries;
  DailySummaryDaoManager get managers => DailySummaryDaoManager(this);
}

class DailySummaryDaoManager {
  final _$DailySummaryDaoMixin _db;
  DailySummaryDaoManager(this._db);
  $$DailySummariesTableTableManager get dailySummaries =>
      $$DailySummariesTableTableManager(
        _db.attachedDatabase,
        _db.dailySummaries,
      );
}
