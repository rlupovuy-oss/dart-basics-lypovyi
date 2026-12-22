import 'person.dart';

/// Student with encapsulated enrollment and grades.
class Student extends Person {
  final List<String> _courses;
  final Map<String, double> _grades;
  final Set<String> skills;
  final int admissionYear;
  Student(
      {required super.id,
      required super.firstName,
      required super.lastName,
      required super.birthDate,
      List<String>? enrolledCourses,
      Map<String, double>? grades,
      Set<String>? skills,
      this.admissionYear = 2025})
      : _courses = {...?enrolledCourses}.toList(),
        _grades = {},
        skills = {...?skills} {
    (grades ?? {}).forEach(addGrade);
  }

  List<String> get enrolledCourses => List.unmodifiable(_courses);
  Map<String, double> get grades => Map.unmodifiable(_grades);
  @override
  String get role => 'Student';
  double get gpa => _grades.isEmpty
      ? 0
      : _grades.values.reduce((a, b) => a + b) / _grades.length;

  void enrollInCourse(String courseId) {
    if (!_courses.contains(courseId)) _courses.add(courseId);
  }

  void addGrade(String courseId, double grade) {
    if (!grade.isFinite || grade < 0 || grade > 100) {
      throw ArgumentError('Оцінка має бути від 0 до 100');
    }
    if (!_courses.contains(courseId)) {
      throw StateError('Студент не записаний на курс $courseId');
    }
    _grades[courseId] = grade;
  }

  List<String> getPassedCourses() =>
      _grades.entries.where((e) => e.value >= 60).map((e) => e.key).toList();
  @override
  String toString() => '$id: $fullName ($age) | GPA ${gpa.toStringAsFixed(2)}';
  Map<String, dynamic> toJson() => {
        'id': id,
        'firstName': firstName,
        'lastName': lastName,
        'birthDate': birthDate.toIso8601String(),
        'enrolledCourses': enrolledCourses,
        'grades': grades,
        'skills': skills.toList(),
        'admissionYear': admissionYear
      };
  factory Student.fromJson(Map<String, dynamic> json) => Student(
      id: json['id'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      birthDate: DateTime.parse(json['birthDate'] as String),
      enrolledCourses:
          List<String>.from(json['enrolledCourses'] as List? ?? []),
      grades: (json['grades'] as Map? ?? {})
          .map((k, v) => MapEntry(k as String, (v as num).toDouble())),
      skills: Set<String>.from(json['skills'] as List? ?? []),
      admissionYear: json['admissionYear'] as int? ?? 2025);
}
