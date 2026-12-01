int calculateAge(String birthdate, {DateTime? now}) {
  final dateOfBirth = DateTime.parse(birthdate);
  final today = now ?? DateTime.now();

  int age = today.year - dateOfBirth.year;

  if (today.month < dateOfBirth.month ||
      (today.month == dateOfBirth.month && today.day < dateOfBirth.day)) {
    age--;
  }

  return age;
}
