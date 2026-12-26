import 'career_path.dart';

class SecondaryTestResult {
  const SecondaryTestResult({
    required this.recommendedPath,
    required this.pathScores,
    required this.pathsByCode,
  });

  final CareerPath recommendedPath;
  final Map<String, double> pathScores;
  final Map<String, CareerPath> pathsByCode;

  List<MapEntry<String, double>> get sortedScores {
    final entries = pathScores.entries.toList()
      ..sort((a, b) {
        final scoreCompare = b.value.compareTo(a.value);
        if (scoreCompare != 0) return scoreCompare;
        return a.key.compareTo(b.key);
      });
    return entries;
  }
}
