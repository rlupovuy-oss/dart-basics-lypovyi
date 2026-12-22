import 'dart:io';
import '../models/student.dart';
import '../models/course.dart';
import '../models/university.dart';

/// Reads the documented simple CSV format (no quoted fields, skills with |).
List<Student> readStudentCsv(String path) {
  final lines =
      File(path).readAsLinesSync().where((l) => l.trim().isNotEmpty).toList();
  if (lines.isEmpty ||
      lines.first !=
          'id,firstName,lastName,birthDate,admissionYear,skills,dart,math') {
    throw const FormatException('Невірні стовпці CSV');
  }
  final out = <Student>[];
  for (final line in lines.skip(1)) {
    final p = line.split(',');
    if (p.length != 8) throw FormatException('Невірний рядок: $line');
    final grades = <String, double>{
      for (final (i, course) in [(6, 'dart'), (7, 'math')])
        if (p[i].isNotEmpty) course: double.parse(p[i])
    };
    out.add(Student(
        id: p[0],
        firstName: p[1],
        lastName: p[2],
        birthDate: DateTime.parse(p[3]),
        admissionYear: int.parse(p[4]),
        skills: p[5].isEmpty ? {} : p[5].split('|').toSet(),
        enrolledCourses: grades.keys.toList(),
        grades: grades));
  }
  return out;
}

University sampleUniversity(List<Student> students) {
  final u = University(name: 'Demo University');
  u.addProfessor(Professor(
      id: 'p1',
      firstName: 'Олена',
      lastName: 'Коваль',
      birthDate: DateTime(1980, 5, 3),
      department: 'IT',
      salary: 24000));
  u.addCourse(Course(
      id: 'dart',
      name: 'Dart',
      description: 'Основи програмування',
      credits: 4,
      instructor: 'p1'));
  u.addCourse(Course(
      id: 'math',
      name: 'Math',
      description: 'Математика',
      credits: 3,
      instructor: 'p1'));
  for (final s in students) {
    u.addStudent(s);
  }
  return u;
}
