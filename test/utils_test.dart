import 'dart:async';
import 'dart:io';
import 'package:dart_basics_lypovyi/utils/calculator.dart';
import 'package:dart_basics_lypovyi/utils/functions.dart';
import 'package:dart_basics_lypovyi/utils/data_processor.dart';
import 'package:dart_basics_lypovyi/utils/sample_data.dart';
import 'package:dart_basics_lypovyi/utils/async_processor.dart';
import 'package:test/test.dart';

void main() {
  group('Calculator and functions', () {
    test('all arithmetic operations', () {
      expect(Calculator.calculate(20, 5, '+'), 25);
      expect(Calculator.calculate(20, 5, '-'), 15);
      expect(Calculator.calculate(20, 5, '*'), 100);
      expect(Calculator.calculate(20, 5, '/'), 4);
      expect(Calculator.calculate(20, 5, '%'), 0);
    });
    test('square handles positive, negative and zero values', () {
      expect(Calculator.square(7), 49);
      expect(Calculator.square(-5), 25);
      expect(Calculator.square(0), 0);
    });
    test('invalid arithmetic', () {
      expect(() => Calculator.calculate(20, 0, '/'), throwsArgumentError);
      expect(() => Calculator.calculate(20, 0, '%'), throwsArgumentError);
      expect(() => Calculator.calculate(20, 5, '?'), throwsArgumentError);
    });
    test('sum, average and formatting', () {
      expect(calculateSum(20, 5), 25);
      expect(calculateAverage([1, 2, 3]), 2);
      expect(calculateAverage([]), 0);
      expect(formatName('A', 'B'), 'A B');
      expect(formatName('а', 'б', middleName: 'в', uppercase: true), 'А В Б');
    });
    test('recursion and closures', () {
      expect(fibonacci(7), 13);
      expect(fibonacci(0), 0);
      expect(factorial(5), 120);
      expect(factorial(0), 1);
      expect(() => factorial(-1), throwsArgumentError);
      expect(() => fibonacci(-1), throwsArgumentError);
      final next = counter();
      expect([next(), next(), next()], [1, 2, 3]);
    });
    test('text analysis handles Ukrainian and spaces', () {
      expect(analyzeText('Привіт світ'),
          {'words': 2, 'characters': 11, 'withoutSpaces': 10});
      expect(
          DataProcessor.countWords('Dart, dart! мова'), {'dart': 2, 'мова': 1});
    });
  });
  group('Data processing', () {
    final s = readStudentCsv('data/students.csv');
    test('filter, unique and common collections', () {
      expect(DataProcessor.filterEvenNumbers([1, 2, 3, 4]), [2, 4]);
      expect(DataProcessor.getUniqueSkills(s),
          containsAll(['Dart', 'Git', 'SQL', 'Python']));
      expect(DataProcessor.findCommonCourses(s), {'dart', 'math'});
      expect(DataProcessor.findCommonCourses([]), isEmpty);
    });
    test('group ranking and averages', () {
      expect(DataProcessor.groupStudentsByYear(s)['2025']!.length, 3);
      expect(DataProcessor.sortStudentsByGPA(s).first['id'], 's2');
      final avg = DataProcessor.calculateAverageGradesByCourse(s);
      expect(avg['dart'], 87);
      expect(avg['math'], 78.75);
      final report = DataProcessor.generateReport(sampleUniversity(s));
      expect(report.first['passed'], 4);
      expect(report.last['passed'], 3);
    });
    test('empty input', () {
      expect(DataProcessor.calculateAverageGradesByCourse([]), isEmpty);
      expect(DataProcessor.sortStudentsByGPA([]), isEmpty);
    });
  });
  group('Asynchronous', () {
    test('fetch, error and timeout', () async {
      expect(await fetchStudentData('s1'), 'Дані s1');
      await expectLater(fetchStudentData('invalid'), throwsStateError);
      await expectLater(
          fetchStudentData('s1').timeout(const Duration(milliseconds: 1)),
          throwsA(isA<TimeoutException>()));
    });
    test('stream transformation', () async {
      final names = await studentStream()
          .where((s) => s.gpa >= 90)
          .map((s) => s.firstName)
          .toList();
      expect(names, ['Роман', 'Анна']);
    });
    test('file round-trip', () async {
      final tmp = await Directory.systemTemp.createTemp('dart_test_');
      try {
        final input = readStudentCsv('data/students.csv');
        final filename = '${tmp.path}/students.json';
        await saveStudentsToFile(input, filename);
        final output = await loadStudentsFromFile(filename);
        expect(output.map((s) => s.toJson()).toList(),
            input.map((s) => s.toJson()).toList());
      } finally {
        await tmp.delete(recursive: true);
      }
    });
  });
}
