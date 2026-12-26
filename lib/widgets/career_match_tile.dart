import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../l10n/l10n_extensions.dart';
import '../models/career_path.dart';

class CareerMatchTile extends StatelessWidget {
  const CareerMatchTile({
    super.key,
    required this.path,
    required this.score,
    required this.rank,
  });

  final CareerPath path;
  final double score;
  final int rank;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final insight = careerInsight(l10n, path.pathCode);

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
        childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
        leading: CircleAvatar(
          radius: 14,
          backgroundColor: rank == 1 ? AppColors.accent : const Color(0x1A0EA5E9),
          child: Text(
            '$rank',
            style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary),
          ),
        ),
        title: Text(
          path.title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        subtitle: Text(path.pathCode),
        trailing: Text(
          '%${score.toStringAsFixed(0)}',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
                color: AppColors.secondary,
              ),
        ),
        children: [
          Text(
            path.description,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 8),
          Text(
            insight,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
