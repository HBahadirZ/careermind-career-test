import 'package:flutter_test/flutter_test.dart';
import 'package:kariyer_testi/models/career_path.dart';
import 'package:kariyer_testi/models/riasec_dimension.dart';
import 'package:kariyer_testi/models/secondary_question.dart';
import 'package:kariyer_testi/services/secondary_scoring_service.dart';

void main() {
  final service = SecondaryScoringService();

  final paths = [
    const CareerPath(
      pathCode: 'R-MECH',
      title: 'Mekanik',
      description: 'Mekanik açıklama',
    ),
    const CareerPath(
      pathCode: 'R-NET',
      title: 'Ağ',
      description: 'Ağ açıklama',
    ),
  ];

  List<SecondaryQuestion> questions() => List.generate(
        20,
        (i) => SecondaryQuestion(
          id: i + 1,
          pathCode: i < 10 ? 'R-MECH' : 'R-NET',
          text: 'Q${i + 1}',
          dimension: RiasecDimension.realistic,
        ),
      );

  group('SecondaryScoringService', () {
    test('picks path with higher normalized score', () {
      final qs = questions();
      final answers = {
        for (var i = 0; i < 10; i++) qs[i].id: 5,
        for (var i = 10; i < 20; i++) qs[i].id: 2,
      };

      final result = service.calculate(
        questions: qs,
        paths: paths,
        answersByQuestionId: answers,
      );

      expect(result.recommendedPath.pathCode, 'R-MECH');
      expect(result.pathScores['R-MECH'], 100);
      expect(result.pathScores['R-NET'], 40);
    });

    test('tie-breaks by alphabetical path code', () {
      final qs = [
        const SecondaryQuestion(
          id: 1,
          pathCode: 'R-NET',
          text: 'N1',
          dimension: RiasecDimension.realistic,
        ),
        const SecondaryQuestion(
          id: 2,
          pathCode: 'R-MECH',
          text: 'M1',
          dimension: RiasecDimension.realistic,
        ),
      ];
      final answers = {1: 3, 2: 3};

      final result = service.calculate(
        questions: qs,
        paths: paths,
        answersByQuestionId: answers,
      );

      expect(result.recommendedPath.pathCode, 'R-MECH');
    });

    test('throws when answer is missing', () {
      expect(
        () => service.calculate(
          questions: questions(),
          paths: paths,
          answersByQuestionId: {1: 4},
        ),
        throwsStateError,
      );
    });
  });
}
