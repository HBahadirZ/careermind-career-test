import 'dart:convert';
import 'dart:math';

import 'package:flutter/services.dart';

import '../models/career_path.dart';
import '../models/riasec_dimension.dart';
import '../models/secondary_question.dart';

class SecondaryDimensionData {
  const SecondaryDimensionData({
    required this.paths,
    required this.questions,
  });

  final List<CareerPath> paths;
  final List<SecondaryQuestion> questions;
}

class SecondaryQuestionRepository {
  List<Map<String, dynamic>>? _cache;
  String _languageCode = 'en';

  void setLanguageCode(String languageCode) {
    if (_languageCode == languageCode) return;
    _languageCode = languageCode;
    clearCache();
  }

  void clearCache() => _cache = null;

  Future<List<Map<String, dynamic>>> _loadRaw({String? languageCode}) async {
    if (languageCode != null) {
      setLanguageCode(languageCode);
    }
    if (_cache != null) return _cache!;
    final raw = await rootBundle.loadString(
      'lib/data/secondary_questions_$_languageCode.json',
    );
    _cache = (jsonDecode(raw) as List<dynamic>)
        .cast<Map<String, dynamic>>();
    return _cache!;
  }

  Future<SecondaryDimensionData> loadForDimension(
    RiasecDimension dimension,
  ) async {
    final all = await _loadRaw();
    final block = all.firstWhere(
      (item) => item['dimension'] == dimension.name,
      orElse: () => throw StateError('No secondary data for $dimension'),
    );

    final paths = <CareerPath>[];
    final questions = <SecondaryQuestion>[];

    for (final pathJson in block['paths'] as List<dynamic>) {
      final map = pathJson as Map<String, dynamic>;
      final path = CareerPath.fromJson(map);
      paths.add(path);

      for (final q in map['questions'] as List<dynamic>) {
        questions.add(
          SecondaryQuestion.fromJson(
            q as Map<String, dynamic>,
            dimension,
            path.pathCode,
          ),
        );
      }
    }

    return SecondaryDimensionData(paths: paths, questions: questions);
  }

  Future<List<SecondaryQuestion>> loadShuffledQuestions(
    RiasecDimension dimension, {
    Random? random,
  }) async {
    final data = await loadForDimension(dimension);
    final rng = random ?? Random();
    final shuffled = List<SecondaryQuestion>.from(data.questions)..shuffle(rng);
    return shuffled;
  }

  Future<List<CareerPath>> loadPaths(RiasecDimension dimension) async {
    final data = await loadForDimension(dimension);
    return data.paths;
  }
}
