import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/riasec_dimension.dart';

class RiasecRadarChart extends StatelessWidget {
  const RiasecRadarChart({
    super.key,
    required this.scores,
    required this.dominantDimension,
  });

  final Map<RiasecDimension, double> scores;
  final RiasecDimension dominantDimension;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: CustomPaint(
        painter: _RadarPainter(
          scores: scores,
          dominantDimension: dominantDimension,
        ),
      ),
    );
  }
}

class _RadarPainter extends CustomPainter {
  _RadarPainter({
    required this.scores,
    required this.dominantDimension,
  });

  final Map<RiasecDimension, double> scores;
  final RiasecDimension dominantDimension;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.shortestSide * 0.34;
    const levelCount = 4;

    final axisPaint = Paint()
      ..color = const Color(0xFFBFD0E0)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    for (var level = 1; level <= levelCount; level++) {
      final r = radius * (level / levelCount);
      final path = Path();
      for (var i = 0; i < RiasecDimension.values.length; i++) {
        final point = _pointFor(center, r, i);
        if (i == 0) {
          path.moveTo(point.dx, point.dy);
        } else {
          path.lineTo(point.dx, point.dy);
        }
      }
      path.close();
      canvas.drawPath(path, axisPaint);
    }

    for (var i = 0; i < RiasecDimension.values.length; i++) {
      canvas.drawLine(center, _pointFor(center, radius, i), axisPaint);
    }

    final dataPath = Path();
    for (var i = 0; i < RiasecDimension.values.length; i++) {
      final dim = RiasecDimension.values[i];
      final score = (scores[dim] ?? 0) / 100;
      final point = _pointFor(center, radius * score, i);
      if (i == 0) {
        dataPath.moveTo(point.dx, point.dy);
      } else {
        dataPath.lineTo(point.dx, point.dy);
      }
    }
    dataPath.close();

    final fill = Paint()
      ..style = PaintingStyle.fill
      ..color = AppColors.secondary.withValues(alpha: 0.28);
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.6
      ..color = AppColors.secondary;

    canvas.drawPath(dataPath, fill);
    canvas.drawPath(dataPath, stroke);

    for (var i = 0; i < RiasecDimension.values.length; i++) {
      final dim = RiasecDimension.values[i];
      final score = (scores[dim] ?? 0) / 100;
      final point = _pointFor(center, radius * score, i);
      final dotPaint = Paint()
        ..style = PaintingStyle.fill
        ..color = dim == dominantDimension ? AppColors.accent : AppColors.primary;
      canvas.drawCircle(point, dim == dominantDimension ? 5.4 : 4.0, dotPaint);

      final labelPoint = _pointFor(center, radius + 24, i);
      final textPainter = TextPainter(
        text: TextSpan(
          text: dim.code,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: dim == dominantDimension ? AppColors.accent : AppColors.primary,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      textPainter.paint(
        canvas,
        Offset(
          labelPoint.dx - textPainter.width / 2,
          labelPoint.dy - textPainter.height / 2,
        ),
      );
    }
  }

  Offset _pointFor(Offset center, double radius, int index) {
    final angle = (-math.pi / 2) + (2 * math.pi / RiasecDimension.values.length) * index;
    return Offset(
      center.dx + radius * math.cos(angle),
      center.dy + radius * math.sin(angle),
    );
  }

  @override
  bool shouldRepaint(covariant _RadarPainter oldDelegate) {
    return oldDelegate.scores != scores ||
        oldDelegate.dominantDimension != dominantDimension;
  }
}
