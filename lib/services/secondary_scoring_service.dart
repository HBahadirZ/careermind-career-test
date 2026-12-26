import '../models/career_path.dart';
import '../models/secondary_question.dart';
import '../models/secondary_test_result.dart';

class SecondaryScoringService {
  static const int minLikert = 1;
  static const int maxLikert = 5;

  SecondaryTestResult calculate({
    required List<SecondaryQuestion> questions,
    required List<CareerPath> paths,
    required Map<int, int> answersByQuestionId,
  }) {
    if (questions.isEmpty) {
      throw ArgumentError('Questions cannot be empty');
    }

    final pathTotals = <String, int>{};
    final pathCounts = <String, int>{};

    for (final path in paths) {
      pathTotals[path.pathCode] = 0;
      pathCounts[path.pathCode] = 0;
    }

    for (final question in questions) {
      final answer = answersByQuestionId[question.id];
      if (answer == null) {
        throw StateError('Missing answer for question ${question.id}');
      }
      if (answer < minLikert || answer > maxLikert) {
        throw ArgumentError('Invalid Likert value: $answer');
      }

      pathTotals[question.pathCode] = pathTotals[question.pathCode]! + answer;
      pathCounts[question.pathCode] = pathCounts[question.pathCode]! + 1;
    }

    final pathScores = <String, double>{};
    for (final path in paths) {
      final count = pathCounts[path.pathCode]!;
      final total = pathTotals[path.pathCode]!;
      final maxPossible = count * maxLikert;
      pathScores[path.pathCode] = maxPossible == 0 ? 0 : (total / maxPossible) * 100;
    }

    final sortedCodes = pathScores.entries.toList()
      ..sort((a, b) {
        final scoreCompare = b.value.compareTo(a.value);
        if (scoreCompare != 0) return scoreCompare;
        return a.key.compareTo(b.key);
      });

    final recommendedCode = sortedCodes.first.key;
    final pathsByCode = {for (final p in paths) p.pathCode: p};
    final recommendedPath = pathsByCode[recommendedCode]!;

    return SecondaryTestResult(
      recommendedPath: recommendedPath,
      pathScores: pathScores,
      pathsByCode: pathsByCode,
    );
  }
}
