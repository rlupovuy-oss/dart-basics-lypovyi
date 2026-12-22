import 'package:dart_basics_lypovyi/models/course.dart';
import 'package:dart_basics_lypovyi/models/student.dart';
import 'package:dart_basics_lypovyi/models/university.dart';
import 'package:test/test.dart';

Student makeStudent([String id = 's1']) => Student(
    id: id,
    firstName: 'Ім’я',
    lastName: 'Прізвище',
    birthDate: DateTime(2003, 1, 1),
    enrolledCourses: ['dart'],
    grades: {'dart': 90},
    skills: {'Dart'});

Professor makeProfessor() => Professor(
    id: 'p1',
    firstName: 'Олена',
    lastName: 'Коваль',
    birthDate: DateTime(1980, 1, 1),
    department: 'IT',
    salary: 22000);

Course makeCourse([String id = 'dart', List<String>? prerequisites]) => Course(
    id: id,
    name: id,
    description: 'Курс',
    credits: 4,
    instructor: 'p1',
    prerequisites: prerequisites);

void main() {
  group('Student', () {
    test('full name role age and initial GPA', () {
      final s = makeStudent();
      expect(s.fullName, 'Ім’я Прізвище');
      expect(s.role, 'Student');
      expect(s.age, greaterThanOrEqualTo(0));
      expect(s.gpa, 90);
    });
    test('duplicate enrollment ignored', () {
      final s = makeStudent();
      s.enrollInCourse('dart');
      expect(s.enrolledCourses, ['dart']);
    });
    test('grade bounds and course enrollment validated', () {
      final s = makeStudent();
      expect(() => s.addGrade('dart', -1), throwsArgumentError);
      expect(() => s.addGrade('dart', 101), throwsArgumentError);
      expect(() => s.addGrade('dart', double.nan), throwsArgumentError);
      expect(() => s.addGrade('other', 80), throwsStateError);
    });
    test('grade replacement and pass threshold', () {
      final s = makeStudent();
      s.addGrade('dart', 59);
      expect(s.getPassedCourses(), isEmpty);
      s.addGrade('dart', 60);
      expect(s.getPassedCourses(), ['dart']);
      expect(s.gpa, 60);
    });
    test('JSON round-trip and read-only grades', () {
      final s = makeStudent();
      final r = Student.fromJson(s.toJson());
      expect(r.toJson(), s.toJson());
      expect(() => r.grades['dart'] = 100, throwsUnsupportedError);
    });
    test('GPA without grades', () {
      expect(
          Student(
                  id: 'z',
                  firstName: 'A',
                  lastName: 'B',
                  birthDate: DateTime(2001))
              .gpa,
          0);
    });
  });
  group('University', () {
    test('duplicate IDs, CRUD, statistics', () {
      final u = University(name: 'Test');
      u.addProfessor(makeProfessor());
      u.addCourse(makeCourse());
      final s1 = makeStudent(), s2 = makeStudent('s2');
      u.addStudent(s1);
      u.addStudent(s2);
      expect(() => u.addStudent(makeStudent()), throwsStateError);
      expect(u.findStudentById('missing'), isNull);
      u.updateGrade('s1', 'dart', 95);
      expect(u.getStudentsByCourse('dart').length, 2);
      expect(u.generateStatistics()['averageGpa'], 92.5);
      expect(u.professors.first.taughtCourses, ['dart']);
      u.removeStudent('s2');
      expect(u.students.length, 1);
      expect(u.generateStatistics()['averageGpa'], 95);
    });
    test('prerequisite eligibility', () {
      final u = University(name: 'Test');
      u.addProfessor(makeProfessor());
      u.addCourse(makeCourse());
      u.addCourse(makeCourse('advanced', ['dart']));
      final s = Student(
          id: 's1', firstName: 'A', lastName: 'B', birthDate: DateTime(2000));
      u.addStudent(s);
      expect(u.getAvailableCoursesForStudent(s.id).map((c) => c.id), ['dart']);
      expect(() => u.enroll(s.id, 'advanced'), throwsStateError);
      u.enroll(s.id, 'dart');
      u.updateGrade(s.id, 'dart', 60);
      expect(
          u.getAvailableCoursesForStudent(s.id).map((c) => c.id), ['advanced']);
      u.enroll(s.id, 'advanced');
      expect(s.enrolledCourses, ['dart', 'advanced']);
    });
    test('polymorphism', () {
      final List<Person> people = [makeStudent(), makeProfessor()];
      expect(people.map((p) => p.role), ['Student', 'Professor']);
    });
    test('invalid relations and credits', () {
      final u = University(name: 'Test');
      expect(() => u.addCourse(makeCourse()), throwsStateError);
      u.addProfessor(makeProfessor());
      expect(() => u.addCourse(makeCourse('x', ['unknown'])), throwsStateError);
      expect(
          () => Course(
              id: 'z',
              name: 'z',
              description: 'z',
              credits: 0,
              instructor: 'p1'),
          throwsArgumentError);
      expect(u.generateStatistics()['averageGpa'], 0.0);
    });
  });
}
