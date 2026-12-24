import 'package:dart_basics_lypovyi/utils/calculator.dart';

void main() {
  print('=== Dart Variables & Types Demo ===');
  demonstrateNumbers();
  demonstrateStrings();
  demonstrateBooleans();
  demonstrateCollections();
  demonstrateNullSafety();
  for (final op in ['+', '-', '*', '/', '%']) {
    print('20 $op 5 = ${Calculator.calculate(20, 5, op)}');
  }
  print('Квадрат 7: ${Calculator.square(7)}');
  print('Квадрат -5: ${Calculator.square(-5)}');
  try {
    Calculator.calculate(20, 0, '/');
  } on ArgumentError catch (e) {
    print('Помилка: ${e.message}');
  }
}

void demonstrateNumbers() {
  int a = 20;
  double b = 5.5;
  num value = a + b;
  print('int: $a; double: $b; num: $value');
  print(
      'Операції: ${a + b}, ${a - b}, ${a * b}, ${a / b}, ${a ~/ b}, ${a % b}');
  print('Перетворення: ${b.toInt()}, ${a.toDouble()}, ${int.parse("42")}');
}

void demonstrateStrings() {
  const name = 'Роман';
  print('Привіт, $name!\nDart\t3');
  const multiline = '''
Перший рядок
Другий рядок''';
  print(multiline);
  print(
      'Довжина: ${name.length}; великі: ${name.toUpperCase()}; contains: ${name.contains("ом")}');
}

void demonstrateBooleans() {
  final ready = 85 >= 60;
  final active = true;
  print(
      'Здав і активний: ${ready && active}; або: ${ready || false}; не здав: ${!ready}');
  print(ready ? 'Залік' : 'Незалік');
}

void demonstrateCollections() {
  final numbers = <int>[1, 2, 3, 4];
  final unique = numbers.toSet();
  unique.add(2);
  final grades = <String, int>{'Dart': 90, 'Math': 85};
  print('List: $numbers, Set: $unique, Map: $grades');
  print(
      'Парні: ${numbers.where((n) => n.isEven).toList()}; предмети: ${grades.keys.toList()}');
}

String greet({required String name}) => 'Вітаю, $name';

void demonstrateNullSafety() {
  String? nickname;
  print(nickname ?? 'Без псевдоніма');
  nickname ??= 'Рома';
  print(nickname.length);
  late final String greeting;
  greeting = greet(name: nickname);
  print(greeting);
}
