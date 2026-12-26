import 'package:flutter/material.dart';

import '../l10n/l10n_extensions.dart';

class LikertScaleSelector extends StatelessWidget {
  const LikertScaleSelector({
    super.key,
    required this.selectedValue,
    required this.onSelected,
  });

  final int? selectedValue;
  final ValueChanged<int> onSelected;

  static const _sizes = <double>[58, 48, 40, 48, 58];
  static const _colors = <Color>[
    Color(0xFFF97316),
    Color(0xFFF59E0B),
    Color(0xFF94A3B8),
    Color(0xFF38BDF8),
    Color(0xFF14B8A6),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(5, (index) {
            final value = index + 1;
            final selected = value == selectedValue;
            return GestureDetector(
              onTap: () => onSelected(value),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                width: _sizes[index],
                height: _sizes[index],
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _colors[index].withValues(alpha: selected ? 1 : 0.35),
                  border: Border.all(
                    color: selected ? Colors.black87 : Colors.transparent,
                    width: 2,
                  ),
                  boxShadow: selected
                      ? const [
                          BoxShadow(
                            color: Color(0x33000000),
                            blurRadius: 12,
                            offset: Offset(0, 6),
                          ),
                        ]
                      : const [],
                ),
                child: Center(
                  child: Text(
                    '$value',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.likert1,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
            Expanded(
              child: Center(
                child: Text(
                  l10n.likert3,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            ),
            Expanded(
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  l10n.likert5,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
