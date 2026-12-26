import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kariyer_testi/app_state.dart';
import 'package:kariyer_testi/l10n/app_localizations.dart';
import 'package:kariyer_testi/main.dart';
import 'package:kariyer_testi/screens/language_selection_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await localeService.load();
    localeService.questionRepository.setLanguageCode('en');
    localeService.secondaryQuestionRepository.setLanguageCode('en');
  });

  testWidgets('Language selection defaults to English', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: LanguageSelectionScreen(localeService: localeService),
      ),
    );

    expect(find.text('Choose your language'), findsOneWidget);
    final englishRadio =
        tester.widget<RadioListTile<String>>(find.byType(RadioListTile<String>).first);
    expect(englishRadio.selected, isTrue);
  });

  testWidgets('Splash then welcome flow renders in English', (tester) async {
    SharedPreferences.setMockInitialValues({
      'has_completed_language_selection': true,
      'selected_locale': 'en',
    });
    await localeService.load();
    localeService.questionRepository.setLanguageCode('en');
    localeService.secondaryQuestionRepository.setLanguageCode('en');

    await tester.pumpWidget(const KariyerTestiApp());
    await tester.pump();

    expect(find.text('Career Mind'), findsOneWidget);
    expect(find.textContaining('RIASEC'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2400));
    await tester.pumpAndSettle();

    expect(find.text('Shape your future with scientific data.'), findsOneWidget);
    expect(find.text('Start Career Analysis'), findsOneWidget);
  });
}
