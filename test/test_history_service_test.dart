import 'package:flutter_test/flutter_test.dart';
import 'package:kariyer_testi/models/career_path.dart';
import 'package:kariyer_testi/models/riasec_dimension.dart';
import 'package:kariyer_testi/models/saved_test_session.dart';
import 'package:kariyer_testi/models/secondary_test_result.dart';
import 'package:kariyer_testi/models/test_result.dart';
import 'package:kariyer_testi/services/test_history_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late TestHistoryService service;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    service = TestHistoryService(prefs: await SharedPreferences.getInstance());
  });

  TestResult samplePrimary() {
    return TestResult(
      dimensionScores: {
        for (final dimension in RiasecDimension.values) dimension: 3.0,
      }..[RiasecDimension.investigative] = 4.8
        ..[RiasecDimension.artistic] = 4.2,
      dominantDimension: RiasecDimension.investigative,
      consistencyScore: 72,
      consistencyLevel: ConsistencyLevel.high,
    );
  }

  SecondaryTestResult sampleSecondary() {
    const path = CareerPath(
      pathCode: 'I-AI',
      title: 'AI Engineer',
      description: 'Build intelligent systems.',
    );
    return const SecondaryTestResult(
      recommendedPath: path,
      pathScores: {'I-AI': 88, 'I-SCI': 70},
      pathsByCode: {
        'I-AI': path,
        'I-SCI': CareerPath(
          pathCode: 'I-SCI',
          title: 'Research Scientist',
          description: 'Explore scientific questions.',
        ),
      },
    );
  }

  test('savePrimary persists and returns session id', () async {
    final id = await service.savePrimary(
      samplePrimary(),
      languageCode: 'en',
    );

    final sessions = await service.loadAll();
    expect(sessions, hasLength(1));
    expect(sessions.first.id, id);
    expect(sessions.first.languageCode, 'en');
    expect(sessions.first.primary.dominantDimension, RiasecDimension.investigative);
    expect(sessions.first.secondary, isNull);
  });

  test('attachSecondary updates matching session', () async {
    final id = await service.savePrimary(
      samplePrimary(),
      languageCode: 'tr',
    );

    await service.attachSecondary(
      id,
      dominantDimension: RiasecDimension.investigative,
      result: sampleSecondary(),
    );

    final sessions = await service.loadAll();
    expect(sessions.first.secondary, isNotNull);
    expect(
      sessions.first.secondary!.result.recommendedPath.title,
      'AI Engineer',
    );
    expect(
      sessions.first.secondary!.dominantDimension,
      RiasecDimension.investigative,
    );
  });

  test('SavedTestSession round-trips through JSON', () {
    final session = SavedTestSession(
      id: 'session-1',
      completedAt: DateTime(2026, 5, 25, 14, 30),
      languageCode: 'es',
      primary: samplePrimary(),
      secondary: SavedSecondarySnapshot(
        dominantDimension: RiasecDimension.investigative,
        result: sampleSecondary(),
      ),
    );

    final restored = SavedTestSession.fromJson(session.toJson());
    expect(restored.id, session.id);
    expect(restored.languageCode, 'es');
    expect(restored.primary.consistencyLevel, ConsistencyLevel.high);
    expect(
      restored.secondary!.result.pathsByCode['I-AI']!.description,
      'Build intelligent systems.',
    );
  });

  test('delete removes session', () async {
    final id = await service.savePrimary(
      samplePrimary(),
      languageCode: 'en',
    );
    await service.delete(id);
    expect(await service.loadAll(), isEmpty);
  });

  test('keeps newest sessions when cap exceeded', () async {
    for (var i = 0; i < 52; i++) {
      await service.savePrimary(
        samplePrimary(),
        languageCode: 'en',
      );
    }

    final sessions = await service.loadAll();
    expect(sessions, hasLength(50));
  });
}
