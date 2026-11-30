import 'package:datingappflutter/common/utils/calculate_age.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final now = DateTime(2026, 8, 30);

  test('returns the age when the birthday already passed this year', () {
    expect(calculateAge('2000-01-15', now: now), 26);
  });

  test('returns one year less when the birthday has not happened yet', () {
    expect(calculateAge('2000-12-15', now: now), 25);
  });

  test('counts the birthday that falls exactly today', () {
    expect(calculateAge('2000-08-30', now: now), 26);
  });

  test('returns 0 for a baby born earlier this year', () {
    expect(calculateAge('2026-01-01', now: now), 0);
  });
}
