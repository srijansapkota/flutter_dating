const minimumAge = 18;
const underageMessage = "You can't sign up as you are under $minimumAge.";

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

bool isUnderage(String birthdate) => calculateAge(birthdate) < minimumAge;
