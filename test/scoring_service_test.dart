import 'package:flutter_test/flutter_test.dart';
import 'package:kariyer_testi/models/question.dart';
import 'package:kariyer_testi/models/riasec_dimension.dart';
import 'package:kariyer_testi/models/test_result.dart';
import 'package:kariyer_testi/services/scoring_service.dart';

void main() {
  final service = ScoringService();

  List<Question> sampleQuestions() => [
        const Question(
          id: 1,
          dimension: RiasecDimension.realistic,
          text: 'R1',
        ),
        const Question(
          id: 2,
          dimension: RiasecDimension.realistic,
          text: 'R2',
        ),
        const Question(
          id: 3,
          dimension: RiasecDimension.investigative,
          text: 'I1',
        ),
      ];

  group('ScoringService', () {
    test('normalizes dimension scores by question count', () {
      final result = service.calculate(
        questions: sampleQuestions(),
        answersByQuestionId: {1: 5, 2: 5, 3: 1},
      );

      expect(result.dimensionScores[RiasecDimension.realistic], 100);
      expect(result.dimensionScores[RiasecDimension.investigative], 20);
      expect(result.dominantDimension, RiasecDimension.realistic);
    });

    test('resolves tie by enum order', () {
      final questions = [
        const Question(
          id: 1,
          dimension: RiasecDimension.artistic,
          text: 'A',
        ),
        const Question(
          id: 2,
          dimension: RiasecDimension.social,
          text: 'S',
        ),
      ];

      final result = service.calculate(
        questions: questions,
        answersByQuestionId: {1: 3, 2: 3},
      );

      expect(result.dominantDimension, RiasecDimension.artistic);
    });

    test('low consistency for identical answers', () {
      final questions = List.generate(
        20,
        (i) => Question(
          id: i + 1,
          dimension: RiasecDimension.values[i % 6],
          text: 'Q${i + 1}',
        ),
      );
      final answers = {for (final q in questions) q.id: 3};

      final result = service.calculate(
        questions: questions,
        answersByQuestionId: answers,
      );

      expect(result.consistencyScore, lessThan(50));
      expect(result.consistencyLevel, ConsistencyLevel.low);
    });

    test('higher consistency for varied answers', () {
      final questions = List.generate(
        20,
        (i) => Question(
          id: i + 1,
          dimension: RiasecDimension.values[i % 6],
          text: 'Q${i + 1}',
        ),
      );
      final answers = {
        for (var i = 0; i < questions.length; i++)
          questions[i].id: (i % 5) + 1,
      };

      final result = service.calculate(
        questions: questions,
        answersByQuestionId: answers,
      );

      expect(result.consistencyScore, greaterThan(50));
    });

    test('throws when answer is missing', () {
      expect(
        () => service.calculate(
          questions: sampleQuestions(),
          answersByQuestionId: {1: 4},
        ),
        throwsStateError,
      );
    });
  });
}
