import 'package:datingappflutter/common/utils/format_relative_time.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final now = DateTime.utc(2026, 8, 30, 12);

  String ago(Duration duration) => now.subtract(duration).toIso8601String();

  test('returns Just now for a few seconds ago', () {
    expect(formatRelativeTime(ago(const Duration(seconds: 30)), now: now), 'Just now');
  });

  test('returns minutes for under an hour', () {
    expect(formatRelativeTime(ago(const Duration(minutes: 30)), now: now), '30m');
  });

  test('returns hours for under a day', () {
    expect(formatRelativeTime(ago(const Duration(hours: 5)), now: now), '5h');
  });

  test('returns Yesterday between 24 and 48 hours', () {
    expect(formatRelativeTime(ago(const Duration(hours: 30)), now: now), 'Yesterday');
  });

  test('returns a date for anything older than 48 hours', () {
    expect(formatRelativeTime(ago(const Duration(days: 5)), now: now), '08/25/2026');
  });
}
