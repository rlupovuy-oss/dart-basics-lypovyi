/// Shared attributes of students and professors.
abstract class Person {
  final String id, firstName, lastName;
  final DateTime birthDate;
  Person(
      {required this.id,
      required this.firstName,
      required this.lastName,
      required this.birthDate});
  String get fullName => '$firstName $lastName';
  int get age {
    final now = DateTime.now();
    return now.year -
        birthDate.year -
        ((now.month < birthDate.month ||
                (now.month == birthDate.month && now.day < birthDate.day))
            ? 1
            : 0);
  }

  String get role;
}
