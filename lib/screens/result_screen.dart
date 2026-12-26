import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../l10n/l10n_extensions.dart';
import '../models/saved_test_session.dart';
import '../models/test_result.dart';
import '../services/locale_service.dart';
import '../widgets/language_menu_button.dart';
import '../widgets/riasec_radar_chart.dart';
import '../widgets/web_ad_scaffold.dart';
import 'secondary_result_screen.dart';
import 'secondary_test_screen.dart';
import 'welcome_screen.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({
    super.key,
    required this.result,
    required this.localeService,
    this.sessionId,
    this.fromHistory = false,
    this.savedSecondary,
  });

  final TestResult result;
  final LocaleService localeService;
  final String? sessionId;
  final bool fromHistory;
  final SavedSecondarySnapshot? savedSecondary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final dominant = result.dominantDimension;
    final topTwo = result.topTwoDimensions;

    return WebAdScaffold(
      appBar: AppBar(
        title: Text(l10n.careerProfileTitle),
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
                    children: [
                      Text(
                        l10n.riasecRadarTitle,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      RiasecRadarChart(
                        scores: result.dimensionScores,
                        dominantDimension: dominant,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.mainDiagnosis,
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: AppColors.mutedText,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        l10n.youAreDigitalArchitect,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${topTwo.first.displayName(l10n)} + ${topTwo.last.displayName(l10n)}',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: AppColors.secondary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        dominant.shortDescription(l10n),
                        style: theme.textTheme.bodyLarge,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      const Icon(Icons.shield_outlined, color: AppColors.secondary),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          '${result.consistencyLevel.label(l10n)} • '
                          '${result.consistencyScore.toStringAsFixed(0)}/100',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              if (fromHistory) ...[
                if (savedSecondary != null) ...[
                  FilledButton.tonal(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => SecondaryResultScreen(
                            dominantDimension: savedSecondary!.dominantDimension,
                            result: savedSecondary!.result,
                            localeService: localeService,
                            fromHistory: true,
                          ),
                        ),
                      );
                    },
                    child: Text(l10n.viewCareerMatchFromHistory),
                  ),
                  const SizedBox(height: 10),
                ],
                FilledButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(l10n.backButton),
                ),
              ] else ...[
                FilledButton.tonal(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => SecondaryTestScreen(
                          dominantDimension: dominant,
                          localeService: localeService,
                          sessionId: sessionId,
                        ),
                      ),
                    );
                  },
                  child: Text(l10n.getSpecificCareerSuggestion),
                ),
                const SizedBox(height: 10),
                FilledButton(
                  onPressed: () {
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute<void>(
                        builder: (_) => WelcomeScreen(localeService: localeService),
                      ),
                      (_) => false,
                    );
                  },
                  child: Text(l10n.restartTest),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
