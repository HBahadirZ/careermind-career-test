import 'dart:async';

import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../l10n/l10n_extensions.dart';
import 'welcome_screen.dart';
import '../app_state.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(milliseconds: 1900), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        PageRouteBuilder<void>(
          transitionDuration: const Duration(milliseconds: 650),
          pageBuilder: (_, __, ___) =>
              WelcomeScreen(localeService: localeService),
          transitionsBuilder: (_, animation, __, child) {
            final curved = CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOutCubic,
            );
            return FadeTransition(
              opacity: curved,
              child: child,
            );
          },
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0, -0.2),
            radius: 1.05,
            colors: [Color(0xFFE7F4FB), AppColors.background, Color(0xFFF1F5F9)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 22),
            child: Column(
              children: [
                const Spacer(),
                Hero(
                  tag: 'app_logo',
                  child: Image.asset(
                    'lib/constants/background removed.png',
                    width: 180,
                    height: 180,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 28),
                Text(
                  l10n.appTitle,
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                const Spacer(),
                Text(
                  l10n.splashTagline,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.mutedText,
                        fontWeight: FontWeight.w500,
                      ),
                ),
                const SizedBox(height: 10),
                const LinearProgressIndicator(minHeight: 3.2),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
