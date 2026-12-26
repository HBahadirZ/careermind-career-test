import 'package:flutter/material.dart';

import '../l10n/l10n_extensions.dart';
import '../screens/welcome_screen.dart';
import '../services/locale_service.dart';

class LanguageMenuButton extends StatelessWidget {
  const LanguageMenuButton({
    super.key,
    required this.localeService,
  });

  final LocaleService localeService;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final current = localeService.languageCode;

    return PopupMenuButton<String>(
      tooltip: l10n.changeLanguage,
      icon: const Icon(Icons.language_rounded),
      onSelected: (code) async {
        if (code == current) return;
        await localeService.setLocale(Locale(code));
        if (!context.mounted) return;
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute<void>(
            builder: (_) => WelcomeScreen(localeService: localeService),
          ),
          (_) => false,
        );
      },
      itemBuilder: (context) => [
        _item(l10n.languageEnglish, 'en', current),
        _item(l10n.languageTurkish, 'tr', current),
        _item(l10n.languageSpanish, 'es', current),
      ],
    );
  }

  PopupMenuEntry<String> _item(String label, String code, String current) {
    return PopupMenuItem<String>(
      value: code,
      child: Row(
        children: [
          if (code == current)
            const Icon(Icons.check_rounded, size: 18)
          else
            const SizedBox(width: 18),
          const SizedBox(width: 8),
          Text(label),
        ],
      ),
    );
  }
}
