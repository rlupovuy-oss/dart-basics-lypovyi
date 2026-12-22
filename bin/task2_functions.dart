import 'package:dart_basics_lypovyi/utils/functions.dart';

void main() {
  print('=== Dart Functions Demo ===');
  testBasicFunctions();
  testAdvancedFunctions();
  testFunctionalProgramming();
  const text = 'Dart — це мова. Dart цікавий!';
  print('Текст: $text');
  print('Аналіз: ${analyzeText(text)}');
}

void testBasicFunctions() {
  print('Сума: ${calculateSum(20, 5)}; середнє: ${calculateAverage([
        85,
        90,
        95
      ])}');
  print(formatName('Роман', 'Липовий',
      middleName: 'Анатолійович', uppercase: true));
}

void testAdvancedFunctions() {
  print('Fibonacci(7): ${fibonacci(7)}; factorial(5): ${factorial(5)}');
  final next = counter();
  print('Closure: ${next()}, ${next()}, ${next()}');
}

void testFunctionalProgramming() {
  final list = [1, 2, 3, 4, 5];
  int apply(int x, int Function(int) f) => f(x);
  print('map: ${list.map((n) => n * n).toList()}');
  print('where: ${list.where((n) => n.isEven).toList()}');
  print(
      'fold: ${list.fold<int>(0, (a, b) => a + b)}; apply: ${apply(4, (n) => n * 2)}');
}
