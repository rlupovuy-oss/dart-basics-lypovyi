import 'dart:async';
import 'dart:convert';
import 'dart:io';
import '../models/student.dart';

/// Simulates a request. No network or private data is used.
Future<String> fetchStudentData(String studentId) async {
  await Future<void>.delayed(const Duration(milliseconds: 120));
  if (studentId == 'invalid') throw StateError('Студента не знайдено');
  return 'Дані $studentId';
}

Future<List<Student>> loadStudentsFromFile(String filename) async {
  final json = jsonDecode(await File(filename).readAsString()) as List;
  return json
      .map((row) => Student.fromJson(Map<String, dynamic>.from(row as Map)))
      .toList();
}

Future<void> saveStudentsToFile(List<Student> students, String filename) async {
  await File(filename).writeAsString(
      '${JsonEncoder.withIndent("  ").convert(students.map((s) => s.toJson()).toList())}\n');
}

Stream<Student> studentStream([List<Student>? records]) async* {
  final source = records ??
      [
        Student(
            id: 's1',
            firstName: 'Роман',
            lastName: 'Липовий',
            birthDate: DateTime(2003, 1, 1),
            enrolledCourses: ['dart'],
            grades: {'dart': 95}),
        Student(
            id: 's2',
            firstName: 'Анна',
            lastName: 'Савчук',
            birthDate: DateTime(2004, 6, 15),
            enrolledCourses: ['dart'],
            grades: {'dart': 90}),
        Student(
            id: 's3',
            firstName: 'Максим',
            lastName: 'Коваль',
            birthDate: DateTime(2002, 9, 10),
            enrolledCourses: ['dart'],
            grades: {'dart': 75})
      ];
  for (final s in source) {
    await Future<void>.delayed(const Duration(milliseconds: 20));
    yield s;
  }
}
