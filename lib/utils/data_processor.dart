import '../models/student.dart';
import '../models/university.dart';
import 'functions.dart';

/// Collection algorithms for university records.
class DataProcessor {
  static List<int> filterEvenNumbers(List<int> numbers) =>
      numbers.where((n) => n.isEven).toList();

  static Map<String, int> countWords(String text) {
    final counts = <String, int>{};
    for (final word in words(text)) {
      counts.update(word, (old) => old + 1, ifAbsent: () => 1);
    }
    return counts;
  }

  static List<Map<String, dynamic>> sortStudentsByGPA(List<Student> students) {
    final ordered = [...students]..sort((a, b) {
        final grade = b.gpa.compareTo(a.gpa);
        return grade == 0 ? a.id.compareTo(b.id) : grade;
      });
    return ordered
        .map((s) => {'id': s.id, 'name': s.fullName, 'gpa': s.gpa})
        .toList();
  }

  static Set<String> getUniqueSkills(List<Student> students) =>
      students.expand((s) => s.skills).toSet();

  static Set<String> findCommonCourses(List<Student> students) {
    if (students.isEmpty) return {};
    return students.skip(1).fold(
        students.first.enrolledCourses.toSet(),
        (common, student) =>
            common.intersection(student.enrolledCourses.toSet()));
  }

  static Map<String, List<Student>> groupStudentsByYear(
      List<Student> students) {
    final groups = <String, List<Student>>{};
    for (final s in students) {
      (groups[s.admissionYear.toString()] ??= []).add(s);
    }
    return groups;
  }

  static Map<String, double> calculateAverageGradesByCourse(
      List<Student> students) {
    final totals = <String, double>{};
    final counts = <String, int>{};
    for (final s in students) {
      for (final entry in s.grades.entries) {
        totals.update(entry.key, (v) => v + entry.value,
            ifAbsent: () => entry.value);
        counts.update(entry.key, (v) => v + 1, ifAbsent: () => 1);
      }
    }
    return totals
        .map((course, total) => MapEntry(course, total / counts[course]!));
  }

  static List<Map<String, dynamic>> generateReport(University university) {
    final averages = calculateAverageGradesByCourse(university.students);
    return university.courses.map((c) {
      final students = university.getStudentsByCourse(c.id);
      final passed = students.where((s) => (s.grades[c.id] ?? -1) >= 60).length;
      return {
        'courseId': c.id,
        'name': c.name,
        'enrolled': students.length,
        'graded': students.where((s) => s.grades.containsKey(c.id)).length,
        'passed': passed,
        'average': averages[c.id]
      };
    }).toList();
  }
}
