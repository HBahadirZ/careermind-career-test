import 'career_path.dart';
import 'riasec_dimension.dart';
import 'secondary_test_result.dart';
import 'test_result.dart';

class SavedSecondarySnapshot {
  const SavedSecondarySnapshot({
    required this.dominantDimension,
    required this.result,
  });

  final RiasecDimension dominantDimension;
  final SecondaryTestResult result;

  Map<String, dynamic> toJson() => {
        'dominantDimension': dominantDimension.name,
        'recommendedPathCode': result.recommendedPath.pathCode,
        'pathScores': result.pathScores,
        'pathsByCode': result.pathsByCode.map(
          (code, path) => MapEntry(code, _careerPathToJson(path)),
        ),
      };

  factory SavedSecondarySnapshot.fromJson(Map<String, dynamic> json) {
    final pathsJson = json['pathsByCode'] as Map<String, dynamic>;
    final pathsByCode = pathsJson.map(
      (code, value) => MapEntry(
        code,
        _careerPathFromJson(value as Map<String, dynamic>),
      ),
    );
    final pathScores = (json['pathScores'] as Map<String, dynamic>).map(
      (key, value) => MapEntry(key, (value as num).toDouble()),
    );
    final recommendedCode = json['recommendedPathCode'] as String;
    return SavedSecondarySnapshot(
      dominantDimension: RiasecDimension.fromJson(
        json['dominantDimension'] as String,
      ),
      result: SecondaryTestResult(
        recommendedPath: pathsByCode[recommendedCode]!,
        pathScores: pathScores,
        pathsByCode: pathsByCode,
      ),
    );
  }
}

class SavedTestSession {
  const SavedTestSession({
    required this.id,
    required this.completedAt,
    required this.languageCode,
    required this.primary,
    this.secondary,
  });

  final String id;
  final DateTime completedAt;
  final String languageCode;
  final TestResult primary;
  final SavedSecondarySnapshot? secondary;

  Map<String, dynamic> toJson() => {
        'id': id,
        'completedAt': completedAt.toUtc().toIso8601String(),
        'languageCode': languageCode,
        'primary': testResultToJson(primary),
        if (secondary != null) 'secondary': secondary!.toJson(),
      };

  factory SavedTestSession.fromJson(Map<String, dynamic> json) {
    return SavedTestSession(
      id: json['id'] as String,
      completedAt: DateTime.parse(json['completedAt'] as String).toLocal(),
      languageCode: json['languageCode'] as String,
      primary: testResultFromJson(json['primary'] as Map<String, dynamic>),
      secondary: json['secondary'] == null
          ? null
          : SavedSecondarySnapshot.fromJson(
              json['secondary'] as Map<String, dynamic>,
            ),
    );
  }

  SavedTestSession copyWith({
    SavedSecondarySnapshot? secondary,
    bool clearSecondary = false,
  }) {
    return SavedTestSession(
      id: id,
      completedAt: completedAt,
      languageCode: languageCode,
      primary: primary,
      secondary: clearSecondary ? null : (secondary ?? this.secondary),
    );
  }
}

Map<String, dynamic> testResultToJson(TestResult result) => {
      'dimensionScores': result.dimensionScores.map(
        (dimension, score) => MapEntry(dimension.name, score),
      ),
      'dominantDimension': result.dominantDimension.name,
      'consistencyScore': result.consistencyScore,
      'consistencyLevel': result.consistencyLevel.name,
    };

TestResult testResultFromJson(Map<String, dynamic> json) {
  final scoresJson = json['dimensionScores'] as Map<String, dynamic>;
  final dimensionScores = scoresJson.map(
    (name, value) => MapEntry(
      RiasecDimension.fromJson(name),
      (value as num).toDouble(),
    ),
  );
  return TestResult(
    dimensionScores: dimensionScores,
    dominantDimension: RiasecDimension.fromJson(
      json['dominantDimension'] as String,
    ),
    consistencyScore: (json['consistencyScore'] as num).toDouble(),
    consistencyLevel: ConsistencyLevel.values.firstWhere(
      (level) => level.name == json['consistencyLevel'],
    ),
  );
}

Map<String, dynamic> _careerPathToJson(CareerPath path) => {
      'pathCode': path.pathCode,
      'title': path.title,
      'description': path.description,
    };

CareerPath _careerPathFromJson(Map<String, dynamic> json) => CareerPath(
      pathCode: json['pathCode'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
    );
