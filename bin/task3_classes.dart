import 'package:dart_basics_lypovyi/models/student.dart';
import 'package:dart_basics_lypovyi/models/course.dart';
import 'package:dart_basics_lypovyi/models/university.dart';

void main() {
  print('=== University Management System Demo ===');
  runUniversityDemo();
}

void runUniversityDemo() {
  final u = University(name: 'Demo University');
  final professor = Professor(
      id: 'p1',
      firstName: 'Олена',
      lastName: 'Коваль',
      birthDate: DateTime(1980, 5, 3),
      department: 'IT',
      salary: 24000);
  u.addProfessor(professor);
  u.addCourse(Course(
      id: 'dart',
      name: 'Dart',
      description: 'Основи Dart',
      credits: 4,
      instructor: 'p1'));
  for (final (id, first, last, grade) in [
    ('s1', 'Роман', 'Липовий', 90.0),
    ('s2', 'Анна', 'Савчук', 90.0),
    ('s3', 'Максим', 'Коваль', 75.0)
  ]) {
    u.addStudent(Student(
        id: id,
        firstName: first,
        lastName: last,
        birthDate: DateTime(2003, 1, 1)));
    u.enroll(id, 'dart');
    u.updateGrade(id, 'dart', grade);
    print('Додано: ${u.requireStudent(id)}');
  }
  print('Пошук s1: ${u.findStudentById("s1")}');
  u.updateGrade('s1', 'dart', 95);
  print('Оновлено бал: ${u.requireStudent("s1").gpa}');
  print(
      'Студенти курсу: ${u.getStudentsByCourse("dart").map((s) => s.fullName).join(", ")}');
  print('Доступні курси s1: ${u.getAvailableCoursesForStudent("s1")}');
  final List<Person> people = [...u.students, ...u.professors];
  for (final p in people) {
    print('${p.role}: ${p.fullName}');
  }
  u.removeStudent('s3');
  print('Видалено Максима (демо-дані)');
  final stats = u.generateStatistics();
  print(
      'Студентів: ${stats["students"]}, викладачів: ${stats["professors"]}, курсів: ${stats["courses"]}, середній бал: ${(stats["averageGpa"] as double).toStringAsFixed(2)}');
}
