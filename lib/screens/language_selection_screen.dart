import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../constants/app_colors.dart';
import '../l10n/l10n_extensions.dart';
import '../services/locale_service.dart';
import 'splash_screen.dart';

class LanguageSelectionScreen extends StatefulWidget {
  const LanguageSelectionScreen({
    super.key,
    required this.localeService,
  });

  final LocaleService localeService;

  @override
  State<LanguageSelectionScreen> createState() => _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState extends State<LanguageSelectionScreen> {
  String _selectedCode = 'en';

  Future<void> _continue() async {
    HapticFeedback.lightImpact();
    await widget.localeService.completeSelection(Locale(_selectedCode));
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const SplashScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFF4FAFF), AppColors.background],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Spacer(),
                Hero(
                  tag: 'app_logo',
                  child: Center(
                    child: Image.asset(
                      'lib/constants/background removed.png',
                      width: 120,
                      height: 120,
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                Text(
                  l10n.chooseLanguageTitle,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineMedium?.copyWith(fontSize: 28),
                ),
                const SizedBox(height: 10),
                Text(
                  l10n.chooseLanguageSubtitle,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: AppColors.mutedText,
                  ),
                ),
                const SizedBox(height: 32),
                RadioGroup<String>(
                  groupValue: _selectedCode,
                  onChanged: (code) {
                    if (code != null) setState(() => _selectedCode = code);
                  },
                  child: Column(
                    children: [
                      _LanguageOption(
                        label: l10n.languageEnglish,
                        code: 'en',
                        selected: _selectedCode == 'en',
                      ),
                      const SizedBox(height: 10),
                      _LanguageOption(
                        label: l10n.languageTurkish,
                        code: 'tr',
                        selected: _selectedCode == 'tr',
                      ),
                      const SizedBox(height: 10),
                      _LanguageOption(
                        label: l10n.languageSpanish,
                        code: 'es',
                        selected: _selectedCode == 'es',
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                FilledButton(
                  onPressed: _continue,
                  child: Text(l10n.continueButton),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LanguageOption extends StatelessWidget {
  const _LanguageOption({
    required this.label,
    required this.code,
    required this.selected,
  });

  final String label;
  final String code;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? AppColors.primary : const Color(0xFFE2E8F0),
            width: selected ? 2 : 1,
          ),
        ),
        child: RadioListTile<String>(
          value: code,
          selected: selected,
          title: Text(
            label,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          activeColor: AppColors.primary,
          contentPadding: EdgeInsets.zero,
        ),
      ),
    );
  }
}
