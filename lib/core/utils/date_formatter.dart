import 'package:intl/intl.dart';

class DateFormatter {
  DateFormatter._();

  static final DateFormat _mediumDate = DateFormat('MMM d, yyyy');
  static final DateFormat _mediumDateTime = DateFormat('MMM d, yyyy · h:mm a');

  static String date(DateTime date) => _mediumDate.format(date);

  static String dateTime(DateTime date) => _mediumDateTime.format(date);

  static String relative(DateTime date) {
    final diff = DateTime.now().difference(date);
    if (diff.inMinutes < 1) return 'just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return _mediumDate.format(date);
  }
}
