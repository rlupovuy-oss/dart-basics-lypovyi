import 'student.dart';
import 'course.dart';
import 'professor.dart';
export 'person.dart';
export 'professor.dart';

/// University aggregate and CRUD rules.
class University {
  final String name;
  final List<Student> _students;
  final List<Professor> _professors;
  final List<Course> _courses;
  University(
      {required this.name,
      List<Student>? students,
      List<Professor>? professors,
      List<Course>? courses})
      : _students = [...?students],
        _professors = [...?professors],
        _courses = [...?courses];
  List<Student> get students => List.unmodifiable(_students);
  List<Professor> get professors => List.unmodifiable(_professors);
  List<Course> get courses => List.unmodifiable(_courses);

  void addStudent(Student s) {
    if (findStudentById(s.id) != null) throw StateError('ID уже існує');
    _students.add(s);
  }

  void removeStudent(String id) {
    _students.removeWhere((s) => s.id == id);
  }

  Student? findStudentById(String id) {
    for (final s in _students) {
      if (s.id == id) return s;
    }
    return null;
  }

  Course? findCourse(String id) {
    for (final c in _courses) {
      if (c.id == id) return c;
    }
    return null;
  }

  void addProfessor(Professor p) {
    if (_professors.any((x) => x.id == p.id)) {
      throw StateError('ID викладача вже існує');
    }
    _professors.add(p);
  }

  void addCourse(Course c) {
    if (findCourse(c.id) != null) throw StateError('Курс уже існує');
    final matches = _professors.where((p) => p.id == c.instructor);
    if (matches.isEmpty) throw StateError('Викладач не знайдений');
    if (c.prerequisites.any((id) => findCourse(id) == null)) {
      throw StateError('Невідома передумова');
    }
    _courses.add(c);
    matches.first.teach(c.id);
  }

  Student requireStudent(String id) =>
      findStudentById(id) ?? (throw StateError('Студент не знайдений'));
  void enroll(String studentId, String courseId) {
    final s = requireStudent(studentId);
    final c = findCourse(courseId) ?? (throw StateError('Курс не знайдений'));
    if (!c.canStudentEnroll(s)) throw StateError('Передумови не виконано');
    s.enrollInCourse(courseId);
  }

  void updateGrade(String studentId, String courseId, double grade) =>
      requireStudent(studentId).addGrade(courseId, grade);
  List<Student> getStudentsByCourse(String courseId) =>
      _students.where((s) => s.enrolledCourses.contains(courseId)).toList();
  List<Course> getAvailableCoursesForStudent(String studentId) {
    final s = requireStudent(studentId);
    return _courses
        .where(
            (c) => !s.enrolledCourses.contains(c.id) && c.canStudentEnroll(s))
        .toList();
  }

  Map<String, dynamic> generateStatistics() {
    final graded = _students.where((s) => s.grades.isNotEmpty).toList();
    return {
      'students': _students.length,
      'professors': _professors.length,
      'courses': _courses.length,
      'averageGpa': graded.isEmpty
          ? 0.0
          : graded.map((s) => s.gpa).reduce((a, b) => a + b) / graded.length
    };
  }
}
