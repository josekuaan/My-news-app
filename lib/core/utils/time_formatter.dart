/// Converts a Unix timestamp (seconds) to a human-readable relative time string.
///
/// Example: `formatRelativeTime(1720000000)` → `"2 hours ago"`
String formatRelativeTime(int timestamp) {
  final DateTime now = DateTime.now();
  final DateTime newsTime =
      DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
  final Duration difference = now.difference(newsTime);

  if (difference.inDays > 0) {
    return '${difference.inDays} day${difference.inDays > 1 ? 's' : ''} ago';
  } else if (difference.inHours > 0) {
    return '${difference.inHours} hour${difference.inHours > 1 ? 's' : ''} ago';
  } else if (difference.inMinutes > 0) {
    return '${difference.inMinutes} minute${difference.inMinutes > 1 ? 's' : ''} ago';
  } else {
    return '${difference.inSeconds} second${difference.inSeconds > 1 ? 's' : ''} ago';
  }
}
