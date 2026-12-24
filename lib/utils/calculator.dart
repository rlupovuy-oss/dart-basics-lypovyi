/// Mathematical operations with input validation.
class Calculator {
  /// Returns the square of [number].
  static num square(num number) => number * number;

  /// Calculates the result of [op] applied to [a] and [b].
  static num calculate(num a, num b, String op) => switch (op) {
        '+' => a + b,
        '-' => a - b,
        '*' => a * b,
        '/' => b == 0 ? throw ArgumentError('Ділення на нуль') : a / b,
        '%' => b == 0 ? throw ArgumentError('Ділення на нуль') : a % b,
        _ => throw ArgumentError('Невідома операція: $op'),
      };
}
