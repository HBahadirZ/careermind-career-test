// ignore_for_file: avoid_print
import 'dart:convert';
import 'dart:io';

import 'locale_maps_en.dart';
import 'locale_maps_es.dart';

void main() {
  _buildMainQuestions('en', localeMapsEn.mainQuestions);
  _buildMainQuestions('es', localeMapsEs.mainQuestions);

  _buildSecondaryQuestions(
    'en',
    localeMapsEn.pathTitles,
    localeMapsEn.pathDescriptions,
    localeMapsEn.secondaryQuestions,
  );
  _buildSecondaryQuestions(
    'es',
    localeMapsEs.pathTitles,
    localeMapsEs.pathDescriptions,
    localeMapsEs.secondaryQuestions,
  );

  print('Locale assets generated successfully.');
  for (final path in [
    'lib/data/questions_en.json',
    'lib/data/questions_es.json',
    'lib/data/secondary_questions_en.json',
    'lib/data/secondary_questions_es.json',
  ]) {
    final lines = File(path).readAsLinesSync().length;
    print('  $path ($lines lines)');
  }
}

void _buildMainQuestions(String locale, Map<int, String> translations) {
  final source = File('lib/data/questions_tr.json');
  final items = (jsonDecode(source.readAsStringSync()) as List)
      .cast<Map<String, dynamic>>();

  if (items.length != 100) {
    stderr.writeln('Expected 100 main questions, got ${items.length}');
    exit(1);
  }

  final output = <Map<String, dynamic>>[];
  for (final item in items) {
    final id = item['id'] as int;
    final text = translations[id];
    if (text == null) {
      stderr.writeln('Missing $locale translation for main question $id');
      exit(1);
    }
    output.add({
      'id': id,
      'dimension': item['dimension'],
      'text': text,
    });
  }

  _writeJson('lib/data/questions_$locale.json', output);
}

void _buildSecondaryQuestions(
  String locale,
  Map<String, String> pathTitles,
  Map<String, String> pathDescriptions,
  Map<int, String> questionTranslations,
) {
  final source = File('lib/data/secondary_questions_tr.json');
  final dimensions = (jsonDecode(source.readAsStringSync()) as List)
      .cast<Map<String, dynamic>>();

  var questionCount = 0;
  final output = <Map<String, dynamic>>[];

  for (final dimension in dimensions) {
    final paths = <Map<String, dynamic>>[];
    for (final path in (dimension['paths'] as List).cast<Map<String, dynamic>>()) {
      final pathCode = path['pathCode'] as String;
      final title = pathTitles[pathCode];
      final description = pathDescriptions[pathCode];
      if (title == null || description == null) {
        stderr.writeln('Missing $locale path metadata for $pathCode');
        exit(1);
      }

      final questions = <Map<String, dynamic>>[];
      for (final question
          in (path['questions'] as List).cast<Map<String, dynamic>>()) {
        questionCount++;
        final id = question['id'] as int;
        final text = questionTranslations[id];
        if (text == null) {
          stderr.writeln('Missing $locale translation for secondary question $id');
          exit(1);
        }
        questions.add({'id': id, 'text': text});
      }

      paths.add({
        'pathCode': pathCode,
        'pathTitle': title,
        'pathDescription': description,
        'questions': questions,
      });
    }

    output.add({
      'dimension': dimension['dimension'],
      'paths': paths,
    });
  }

  if (questionCount != 240) {
    stderr.writeln('Expected 240 secondary questions, got $questionCount');
    exit(1);
  }

  _writeJson('lib/data/secondary_questions_$locale.json', output);
}

void _writeJson(String path, Object data) {
  final file = File(path);
  file.parent.createSync(recursive: true);
  file.writeAsStringSync('${const JsonEncoder.withIndent('  ').convert(data)}\n');
}
