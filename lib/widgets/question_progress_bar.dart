import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class QuestionProgressBar extends StatelessWidget {
  const QuestionProgressBar({
    super.key,
    required this.value,
  });

  final double value;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: value.clamp(0, 1)),
      duration: const Duration(milliseconds: 420),
      curve: Curves.easeInOutCubic,
      builder: (context, animatedValue, _) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(99),
          child: LinearProgressIndicator(
            value: animatedValue,
            minHeight: 8,
            valueColor: const AlwaysStoppedAnimation(AppColors.secondary),
            backgroundColor: const Color(0xFFDCE8F2),
          ),
        );
      },
    );
  }
}
