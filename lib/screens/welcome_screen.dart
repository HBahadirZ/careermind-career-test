import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../constants/app_colors.dart';
import '../l10n/l10n_extensions.dart';
import '../services/locale_service.dart';
import '../widgets/language_menu_button.dart';
import '../widgets/metric_card.dart';
import '../widgets/web_ad_scaffold.dart';
import 'test_history_screen.dart';
import 'test_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({
    super.key,
    required this.localeService,
  });

  final LocaleService localeService;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;

    return WebAdScaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFF4FAFF), AppColors.background],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight - 34),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Align(
                        alignment: Alignment.topRight,
                        child: LanguageMenuButton(localeService: localeService),
                      ),
                      const SizedBox(height: 6),
                      Hero(
                        tag: 'app_logo',
                        child: Align(
                          alignment: Alignment.topCenter,
                          child: Image.asset(
                            'lib/constants/background removed.png',
                            width: 96,
                            height: 96,
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        l10n.welcomeHeadline,
                        style: theme.textTheme.headlineMedium?.copyWith(fontSize: 30),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        l10n.welcomeBody,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: AppColors.mutedText,
                        ),
                      ),
                      const SizedBox(height: 24),
                      MetricCard(
                        icon: Icons.schedule_rounded,
                        title: l10n.metricDurationTitle,
                        subtitle: l10n.metricDurationSubtitle,
                      ),
                      const SizedBox(height: 12),
                      MetricCard(
                        icon: Icons.quiz_outlined,
                        title: l10n.metricQuestionsTitle,
                        subtitle: l10n.metricQuestionsSubtitle,
                      ),
                      const SizedBox(height: 12),
                      MetricCard(
                        icon: Icons.verified_user_outlined,
                        title: l10n.metricAccuracyTitle,
                        subtitle: l10n.metricAccuracySubtitle,
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: () {
                            HapticFeedback.lightImpact();
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => TestScreen(
                                  localeService: localeService,
                                ),
                              ),
                            );
                          },
                          child: Text(l10n.startCareerAnalysis),
                        ),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => TestHistoryScreen(
                                  localeService: localeService,
                                ),
                              ),
                            );
                          },
                          child: Text(l10n.viewPastResults),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
