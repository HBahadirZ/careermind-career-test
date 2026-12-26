import 'riasec_dimension.dart';

class SecondaryQuestion {
  const SecondaryQuestion({
    required this.id,
    required this.pathCode,
    required this.text,
    required this.dimension,
  });

  final int id;
  final String pathCode;
  final String text;
  final RiasecDimension dimension;

  factory SecondaryQuestion.fromJson(
    Map<String, dynamic> json,
    RiasecDimension dimension,
    String pathCode,
  ) {
    return SecondaryQuestion(
      id: json['id'] as int,
      pathCode: pathCode,
      text: json['text'] as String,
      dimension: dimension,
    );
  }
}
