import 'person.dart';

/// Teaching role in university.
class Professor extends Person {
  final String department;
  final double salary;
  final List<String> _taughtCourses;
  Professor(
      {required super.id,
      required super.firstName,
      required super.lastName,
      required super.birthDate,
      required this.department,
      required this.salary,
      List<String>? taughtCourses})
      : _taughtCourses = [...?taughtCourses] {
    if (!salary.isFinite || salary < 0) {
      throw ArgumentError('Некоректна зарплата');
    }
  }
  List<String> get taughtCourses => List.unmodifiable(_taughtCourses);
  @override
  String get role => 'Professor';
  void teach(String courseId) {
    if (!_taughtCourses.contains(courseId)) _taughtCourses.add(courseId);
  }

  void stopTeaching(String courseId) => _taughtCourses.remove(courseId);
}
