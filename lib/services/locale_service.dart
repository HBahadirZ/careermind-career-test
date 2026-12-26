import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'question_repository.dart';
import 'secondary_question_repository.dart';

class LocaleService extends ChangeNotifier {
  LocaleService({
    QuestionRepository? questionRepository,
    SecondaryQuestionRepository? secondaryQuestionRepository,
  })  : _questionRepository = questionRepository ?? QuestionRepository(),
        _secondaryQuestionRepository =
            secondaryQuestionRepository ?? SecondaryQuestionRepository();

  static const _localeKey = 'selected_locale';
  static const _selectionCompleteKey = 'has_completed_language_selection';

  final QuestionRepository _questionRepository;
  final SecondaryQuestionRepository _secondaryQuestionRepository;

  Locale _locale = const Locale('en');
  bool _hasCompletedLanguageSelection = false;
  bool _loaded = false;

  Locale get locale => _locale;
  String get languageCode => _locale.languageCode;
  bool get hasCompletedLanguageSelection => _hasCompletedLanguageSelection;
  bool get isLoaded => _loaded;

  static const supportedLanguageCodes = ['en', 'tr', 'es'];

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final code = prefs.getString(_localeKey);
    if (code != null && supportedLanguageCodes.contains(code)) {
      _locale = Locale(code);
    }
    _hasCompletedLanguageSelection =
        prefs.getBool(_selectionCompleteKey) ?? false;
    _questionRepository.setLanguageCode(_locale.languageCode);
    _secondaryQuestionRepository.setLanguageCode(_locale.languageCode);
    _loaded = true;
    notifyListeners();
  }

  Future<void> completeSelection(Locale locale) async {
    await setLocale(locale, markSelectionComplete: true);
  }

  Future<void> setLocale(
    Locale locale, {
    bool markSelectionComplete = false,
  }) async {
    if (!supportedLanguageCodes.contains(locale.languageCode)) return;

    _locale = locale;
    if (markSelectionComplete) {
      _hasCompletedLanguageSelection = true;
    }

    _questionRepository.setLanguageCode(locale.languageCode);
    _secondaryQuestionRepository.setLanguageCode(locale.languageCode);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_localeKey, locale.languageCode);
    if (markSelectionComplete) {
      await prefs.setBool(_selectionCompleteKey, true);
    }
    notifyListeners();
  }

  QuestionRepository get questionRepository => _questionRepository;
  SecondaryQuestionRepository get secondaryQuestionRepository =>
      _secondaryQuestionRepository;
}
