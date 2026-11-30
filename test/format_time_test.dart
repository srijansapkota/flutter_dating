import 'package:datingappflutter/common/utils/format_time.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final now = DateTime.utc(2026, 8, 30, 12);

  String ago(Duration duration) => now.subtract(duration).toIso8601String();

  test('returns Just now for a few seconds ago', () {
    expect(formatTime(ago(const Duration(seconds: 30)), now: now), 'Just now');
  });

  test('returns minutes for under an hour', () {
    expect(formatTime(ago(const Duration(minutes: 30)), now: now), '30m');
  });

  test('returns hours for under a day', () {
    expect(formatTime(ago(const Duration(hours: 5)), now: now), '5h');
  });

  test('returns Yesterday between 24 and 48 hours', () {
    expect(formatTime(ago(const Duration(hours: 30)), now: now), 'Yesterday');
  });

  test('returns a date for anything older than 48 hours', () {
    expect(formatTime(ago(const Duration(days: 5)), now: now), '08/25/2026');
  });
}
