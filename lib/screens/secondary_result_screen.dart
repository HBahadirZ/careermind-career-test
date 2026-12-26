import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../l10n/l10n_extensions.dart';
import '../models/riasec_dimension.dart';
import '../models/secondary_test_result.dart';
import '../services/locale_service.dart';
import '../widgets/career_match_tile.dart';
import '../widgets/language_menu_button.dart';
import '../widgets/web_ad_scaffold.dart';
import 'welcome_screen.dart';

class SecondaryResultScreen extends StatelessWidget {
  const SecondaryResultScreen({
    super.key,
    required this.dominantDimension,
    required this.result,
    required this.localeService,
    this.fromHistory = false,
  });

  final RiasecDimension dominantDimension;
  final SecondaryTestResult result;
  final LocaleService localeService;
  final bool fromHistory;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final sortedScores = result.sortedScores;
    final top = result.recommendedPath;

    return WebAdScaffold(
      appBar: AppBar(
        title: Text(l10n.specificCareerMatchTitle),
        actions: [
          if (!fromHistory) LanguageMenuButton(localeService: localeService),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 0, 18, 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.primaryField(dominantDimension.displayName(l10n)),
                        style: theme.textTheme.labelLarge?.copyWith(color: AppColors.mutedText),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        top.title,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        l10n.matchScore(
                          top.pathCode,
                          (result.pathScores[top.pathCode] ?? 0).toStringAsFixed(0),
                        ),
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: AppColors.secondary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(top.description, style: theme.textTheme.bodyLarge),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                l10n.allCareerPaths,
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 10),
              ...sortedScores.asMap().entries.map((entry) {
                final rank = entry.key + 1;
                final code = entry.value.key;
                final score = entry.value.value;
                final path = result.pathsByCode[code]!;
                return CareerMatchTile(path: path, score: score, rank: rank);
              }),
              const SizedBox(height: 10),
              FilledButton(
                onPressed: () {
                  if (fromHistory) {
                    Navigator.of(context).pop();
                    return;
                  }
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute<void>(
                      builder: (_) => WelcomeScreen(localeService: localeService),
                    ),
                    (_) => false,
                  );
                },
                child: Text(fromHistory ? l10n.backButton : l10n.restartTest),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
