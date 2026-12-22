import 'student.dart';

/// Course and its prerequisites.
class Course {
  final String id, name, description, instructor;
  final int credits;
  final List<String> prerequisites;
  Course(
      {required this.id,
      required this.name,
      required this.description,
      required this.credits,
      required this.instructor,
      List<String>? prerequisites})
      : prerequisites = List.unmodifiable(prerequisites ?? []) {
    if (credits <= 0) throw ArgumentError('Кредити мають бути додатні');
  }
  bool hasPrerequisites() => prerequisites.isNotEmpty;
  bool canStudentEnroll(Student student) =>
      prerequisites.every(student.getPassedCourses().contains);
  @override
  String toString() => '$name ($id, $credits кредитів)';
}
