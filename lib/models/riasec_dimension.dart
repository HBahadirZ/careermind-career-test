enum RiasecDimension {
  realistic,
  investigative,
  artistic,
  social,
  enterprising,
  conventional;

  static RiasecDimension fromJson(String value) {
    return RiasecDimension.values.firstWhere(
      (d) => d.name == value,
      orElse: () => throw ArgumentError('Unknown dimension: $value'),
    );
  }

  String get code => switch (this) {
        RiasecDimension.realistic => 'R',
        RiasecDimension.investigative => 'I',
        RiasecDimension.artistic => 'A',
        RiasecDimension.social => 'S',
        RiasecDimension.enterprising => 'E',
        RiasecDimension.conventional => 'C',
      };
}
