/// Basic functions, recursion and text analysis.
library;

int calculateSum(int a, int b) => a + b;

double calculateAverage(List<double> numbers) => numbers.isEmpty
    ? 0
    : numbers.fold<double>(0, (a, b) => a + b) / numbers.length;

String formatName(String firstName, String lastName,
    {String? middleName, bool uppercase = false}) {
  final full = [
    firstName,
    if (middleName != null && middleName.isNotEmpty) middleName,
    lastName
  ].join(' ');
  return uppercase ? full.toUpperCase() : full;
}

int fibonacci(int n) {
  if (n < 0) throw ArgumentError('n >= 0');
  // Recursive computation with memoization.
  final cache = <int, int>{0: 0, 1: 1};
  int fib(int k) => cache[k] ??= fib(k - 1) + fib(k - 2);
  return fib(n);
}

int factorial(int n) {
  if (n < 0) throw ArgumentError('n >= 0');
  return n <= 1 ? 1 : n * factorial(n - 1);
}

int Function() counter() {
  var n = 0;
  return () => ++n;
}

List<String> words(String text) => RegExp(r"[\p{L}\p{N}]+", unicode: true)
    .allMatches(text.toLowerCase())
    .map((m) => m.group(0)!)
    .toList();

Map<String, int> analyzeText(String text) => {
      'words': words(text).length,
      'characters': text.runes.length,
      'withoutSpaces': text.replaceAll(RegExp(r'\s'), '').runes.length,
    };
