import 'riasec_dimension.dart';

enum ConsistencyLevel { high, medium, low }

class TestResult {
  const TestResult({
    required this.dimensionScores,
    required this.dominantDimension,
    required this.consistencyScore,
    required this.consistencyLevel,
  });

  final Map<RiasecDimension, double> dimensionScores;
  final RiasecDimension dominantDimension;
  final double consistencyScore;
  final ConsistencyLevel consistencyLevel;

  List<RiasecDimension> get topTwoDimensions {
    final sorted = dimensionScores.entries.toList()
      ..sort((a, b) {
        final scoreCompare = b.value.compareTo(a.value);
        if (scoreCompare != 0) return scoreCompare;
        return a.key.index.compareTo(b.key.index);
      });

    return sorted.take(2).map((e) => e.key).toList();
  }
}
