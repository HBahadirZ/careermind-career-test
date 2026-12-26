import 'dart:math';

import '../models/question.dart';
import '../models/riasec_dimension.dart';
import '../models/test_result.dart';

class ScoringService {
  static const int minLikert = 1;
  static const int maxLikert = 5;
  static const double varianceWeight = 0.6;
  static const double patternWeight = 0.4;
  static const int longRunThreshold = 6;

  TestResult calculate({
    required List<Question> questions,
    required Map<int, int> answersByQuestionId,
  }) {
    if (questions.isEmpty) {
      throw ArgumentError('Questions cannot be empty');
    }

    final dimensionTotals = <RiasecDimension, int>{};
    final dimensionCounts = <RiasecDimension, int>{};

    for (final dimension in RiasecDimension.values) {
      dimensionTotals[dimension] = 0;
      dimensionCounts[dimension] = 0;
    }

    final orderedAnswers = <int>[];

    for (final question in questions) {
      final answer = answersByQuestionId[question.id];
      if (answer == null) {
        throw StateError('Missing answer for question ${question.id}');
      }
      if (answer < minLikert || answer > maxLikert) {
        throw ArgumentError('Invalid Likert value: $answer');
      }

      dimensionTotals[question.dimension] =
          dimensionTotals[question.dimension]! + answer;
      dimensionCounts[question.dimension] =
          dimensionCounts[question.dimension]! + 1;
      orderedAnswers.add(answer);
    }

    final dimensionScores = <RiasecDimension, double>{};
    for (final dimension in RiasecDimension.values) {
      final count = dimensionCounts[dimension]!;
      final total = dimensionTotals[dimension]!;
      final maxPossible = count * maxLikert;
      dimensionScores[dimension] = maxPossible == 0
          ? 0
          : (total / maxPossible) * 100;
    }

    final dominantDimension = _resolveDominant(dimensionScores);
    final varianceScore = _varianceConsistencyScore(orderedAnswers);
    final patternScore = _patternConsistencyScore(orderedAnswers);
    final consistencyScore =
        (varianceScore * varianceWeight) + (patternScore * patternWeight);

    return TestResult(
      dimensionScores: dimensionScores,
      dominantDimension: dominantDimension,
      consistencyScore: consistencyScore,
      consistencyLevel: _consistencyLevel(consistencyScore),
    );
  }

  RiasecDimension _resolveDominant(
    Map<RiasecDimension, double> scores,
  ) {
    final sorted = scores.entries.toList()
      ..sort((a, b) {
        final scoreCompare = b.value.compareTo(a.value);
        if (scoreCompare != 0) return scoreCompare;
        return a.key.index.compareTo(b.key.index);
      });
    return sorted.first.key;
  }

  double _varianceConsistencyScore(List<int> answers) {
    if (answers.isEmpty) return 0;

    final mean = answers.reduce((a, b) => a + b) / answers.length;
    final variance =
        answers.map((v) => pow(v - mean, 2)).reduce((a, b) => a + b) /
            answers.length;

    // Population variance for Likert 1-5 is max at 4 when evenly split extremes.
    const maxVariance = 4.0;
    final normalizedVariance = (variance / maxVariance).clamp(0.0, 1.0);
    return normalizedVariance * 100;
  }

  double _patternConsistencyScore(List<int> answers) {
    if (answers.isEmpty) return 0;

    var longestRun = 1;
    var currentRun = 1;

    for (var i = 1; i < answers.length; i++) {
      if (answers[i] == answers[i - 1]) {
        currentRun++;
        if (currentRun > longestRun) longestRun = currentRun;
      } else {
        currentRun = 1;
      }
    }

    final excessRun = max(0, longestRun - longRunThreshold);
    final penalty = (excessRun * 12).clamp(0, 100);
    return (100 - penalty).toDouble();
  }

  ConsistencyLevel _consistencyLevel(double score) {
    if (score >= 70) return ConsistencyLevel.high;
    if (score >= 45) return ConsistencyLevel.medium;
    return ConsistencyLevel.low;
  }
}
