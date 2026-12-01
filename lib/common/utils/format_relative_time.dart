String formatRelativeTime(String timestamp, {DateTime? now}) {
  final dateTime = DateTime.parse(timestamp);
  final currentTime = now ?? DateTime.now();
  final elapsed = currentTime.difference(dateTime);

  if (elapsed.inMinutes <= 1) {
    return 'Just now';
  }

  if (elapsed.inMinutes < 60) {
    return '${elapsed.inMinutes}m';
  }

  if (elapsed.inHours < 24) {
    return '${elapsed.inHours}h';
  }

  if (elapsed.inHours < 48) {
    return 'Yesterday';
  }

  final month = dateTime.month.toString().padLeft(2, '0');
  final day = dateTime.day.toString().padLeft(2, '0');

  return '$month/$day/${dateTime.year}';
}
