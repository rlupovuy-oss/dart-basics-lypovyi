import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:dart_basics_lypovyi/utils/async_processor.dart';
import 'package:dart_basics_lypovyi/utils/sample_data.dart';
import 'package:dart_basics_lypovyi/utils/data_processor.dart';

Future<void> main() async {
  print('=== Dart Async Programming Demo ===');
  await demonstrateFutures();
  await demonstrateStreams();
  await demonstrateFileOperations();
}

Future<void> demonstrateFutures() async {
  final ids = ['s1', 's2', 's3'];
  var watch = Stopwatch()..start();
  final sequential = <String>[];
  for (final id in ids) {
    sequential.add(await fetchStudentData(id));
  }
  watch.stop();
  final seq = watch.elapsedMilliseconds;
  watch = Stopwatch()..start();
  final parallel = await Future.wait(ids.map(fetchStudentData));
  watch.stop();
  print('Послідовно: $sequential; $seq мс');
  print('Паралельно: $parallel; ${watch.elapsedMilliseconds} мс');
  try {
    await fetchStudentData('invalid');
  } on StateError catch (e) {
    print('Помилка: ${e.message}');
  }
  try {
    await fetchStudentData('s1').timeout(const Duration(milliseconds: 10));
  } on TimeoutException {
    print('Таймаут оброблено');
  }
}

Future<void> demonstrateStreams() async {
  final listener = studentStream()
      .where((s) => s.gpa >= 90)
      .map((s) => s.fullName)
      .listen((name) => print('Stream: $name'));
  await listener.asFuture<void>();
}

Future<void> demonstrateFileOperations() async {
  await Directory('reports').create(recursive: true);
  final students = readStudentCsv('data/students.csv');
  await saveStudentsToFile(students, 'reports/students.json');
  final loaded = await loadStudentsFromFile('reports/students.json');
  final report = DataProcessor.calculateAverageGradesByCourse(loaded);
  await File('reports/async_result.json').writeAsString(
      '${JsonEncoder.withIndent("  ").convert({
        'students': loaded.length,
        'averages': report
      })}\n');
  print('JSON: прочитано ${loaded.length} записів; результат: $report');
  print('Створено reports/students.json і async_result.json');
}
