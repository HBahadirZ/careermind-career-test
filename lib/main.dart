import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:kariyer_testi/l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'app_state.dart';
import 'screens/language_selection_screen.dart';
import 'screens/splash_screen.dart';
import 'services/adsense_service.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (kIsWeb) {
    adsenseService.initialize();
  }
  await localeService.load();
  localeService.questionRepository.setLanguageCode(localeService.languageCode);
  localeService.secondaryQuestionRepository
      .setLanguageCode(localeService.languageCode);
  runApp(const KariyerTestiApp());
}

class KariyerTestiApp extends StatelessWidget {
  const KariyerTestiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: localeService,
      builder: (context, _) {
        if (!localeService.isLoaded) {
          return const MaterialApp(
            home: Scaffold(
              body: Center(child: CircularProgressIndicator()),
            ),
          );
        }

        return MaterialApp(
          title: 'Career Mind',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          locale: localeService.locale,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: localeService.hasCompletedLanguageSelection
              ? const SplashScreen()
              : LanguageSelectionScreen(localeService: localeService),
        );
      },
    );
  }
}
