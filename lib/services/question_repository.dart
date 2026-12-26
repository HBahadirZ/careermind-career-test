import 'dart:convert';
import 'dart:math';

import 'package:flutter/services.dart';

import '../models/question.dart';

class QuestionRepository {
  List<Question>? _cache;
  String _languageCode = 'en';

  void setLanguageCode(String languageCode) {
    if (_languageCode == languageCode) return;
    _languageCode = languageCode;
    clearCache();
  }

  void clearCache() => _cache = null;

  Future<List<Question>> loadQuestions({String? languageCode}) async {
    if (languageCode != null) {
      setLanguageCode(languageCode);
    }
    if (_cache != null) return _cache!;

    final raw = await rootBundle.loadString(
      'lib/data/questions_$_languageCode.json',
    );
    final list = jsonDecode(raw) as List<dynamic>;
    _cache = list
        .map((item) => Question.fromJson(item as Map<String, dynamic>))
        .toList();
    return _cache!;
  }

  Future<List<Question>> loadShuffledQuestions({
    Random? random,
    String? languageCode,
  }) async {
    final questions = await loadQuestions(languageCode: languageCode);
    final rng = random ?? Random();
    final shuffled = List<Question>.from(questions)..shuffle(rng);
    return shuffled;
  }
}
