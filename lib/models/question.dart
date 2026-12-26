import 'riasec_dimension.dart';

class Question {
  const Question({
    required this.id,
    required this.dimension,
    required this.text,
  });

  final int id;
  final RiasecDimension dimension;
  final String text;

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'] as int,
      dimension: RiasecDimension.fromJson(json['dimension'] as String),
      text: json['text'] as String,
    );
  }
}
