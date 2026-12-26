class CareerPath {
  const CareerPath({
    required this.pathCode,
    required this.title,
    required this.description,
  });

  final String pathCode;
  final String title;
  final String description;

  factory CareerPath.fromJson(Map<String, dynamic> json) {
    return CareerPath(
      pathCode: json['pathCode'] as String,
      title: json['pathTitle'] as String,
      description: json['pathDescription'] as String,
    );
  }
}
