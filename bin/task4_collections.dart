import 'dart:convert';
import 'dart:io';
import 'package:dart_basics_lypovyi/utils/data_processor.dart';
import 'package:dart_basics_lypovyi/utils/sample_data.dart';

void main() {
  print('=== Dart Collections & Data Processing Demo ===');
  demonstrateLists();
  demonstrateSets();
  demonstrateMaps();
  demonstrateAdvancedOperations();
}

void demonstrateLists() {
  final numbers = [6, 4, 3, 1, 2, 5];
  print('Сортування: ${[...numbers]..sort()}');
  print('map: ${numbers.map((n) => n * n).toList()}');
  print('where: ${DataProcessor.filterEvenNumbers(numbers)}');
  print(
      'fold: ${numbers.fold<int>(0, (a, b) => a + b)}; reduce: ${numbers.reduce((a, b) => a + b)}');
}

void demonstrateSets() {
  final a = {'Dart', 'Git'}, b = {'Git', 'SQL'};
  print('union: ${a.union(b)}; intersection: ${a.intersection(b)}');
}

void demonstrateMaps() {
  print('Слова: ${DataProcessor.countWords("Dart це мова Dart")}');
}

void demonstrateAdvancedOperations() {
  final students = readStudentCsv('data/students.csv');
  final university = sampleUniversity(students);
  final ranked = DataProcessor.sortStudentsByGPA(students);
  final averages = DataProcessor.calculateAverageGradesByCourse(students);
  final groups = DataProcessor.groupStudentsByYear(students)
      .map((k, v) => MapEntry(k, v.map((s) => s.fullName).toList()));
  final report = DataProcessor.generateReport(university);
  print('Рейтинг: $ranked');
  print('Навички: ${DataProcessor.getUniqueSkills(students)}');
  print('Спільні курси: ${DataProcessor.findCommonCourses(students)}');
  print('Групи за роками вступу: $groups');
  print('Середні бали: $averages');
  print('Звіт: $report');
  Directory('reports').createSync(recursive: true);
  final json = JsonEncoder.withIndent('  ').convert({
    'statistics': university.generateStatistics(),
    'ranking': ranked,
    'groups': groups,
    'courseAverages': averages,
    'courses': report
  });
  File('reports/analysis.json').writeAsStringSync('$json\n');
  final csv = StringBuffer('course,enrolled,graded,passed,average\n');
  for (final row in report) {
    csv.writeln(
        '${row["courseId"]},${row["enrolled"]},${row["graded"]},${row["passed"]},${(row["average"] as double?)?.toStringAsFixed(2) ?? ""}');
  }
  File('reports/course_report.csv').writeAsStringSync(csv.toString());
  final chart = StringBuffer(
      '<svg xmlns="http://www.w3.org/2000/svg" width="540" height="240" viewBox="0 0 540 240">\n<rect width="540" height="240" fill="#f7f7f9"/><text x="20" y="35" font-family="sans-serif" font-size="21">Course average (0–100)</text>');
  var y = 70;
  for (final entry in averages.entries) {
    chart.write(
        '<text x="20" y="${y + 20}" font-family="sans-serif" font-size="16">${entry.key}</text><rect x="105" y="$y" width="400" height="26" rx="4" fill="#dedee7"/><rect x="105" y="$y" width="${entry.value * 4}" height="26" rx="4" fill="#6052a6"/><text x="111" y="${y + 19}" font-family="sans-serif" font-size="14" fill="white">${entry.value.toStringAsFixed(2)}</text>');
    y += 50;
  }
  chart.writeln('</svg>');
  File('reports/grade_chart.svg').writeAsStringSync(chart.toString());
  final sw = Stopwatch()..start();
  for (var i = 0; i < 10000; i++) {
    DataProcessor.calculateAverageGradesByCourse(students);
  }
  sw.stop();
  print(
      'Benchmark: 10000 розрахунків середнього бала: ${sw.elapsedMicroseconds} мкс');
  print('Створено reports/analysis.json, course_report.csv і grade_chart.svg');
}
