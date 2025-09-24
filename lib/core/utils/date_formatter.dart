import 'package:intl/intl.dart';

class DateFormatter {
  static String format(String dateString) {
    final date = DateTime.tryParse(dateString);
    if (date == null) return dateString;
    return DateFormat('yyyy-MM-dd – kk:mm').format(date);
  }

  static String relativeFrom(DateTime? dateTime) {
    if (dateTime == null) return '';
    final now = DateTime.now();
    final diff = now.difference(dateTime);

    if (diff.inSeconds < 60) return 'just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';

    final weeks = (diff.inDays / 7).floor();
    if (weeks < 5) return '${weeks}w ago';

    final months = (diff.inDays / 30).floor();
    if (months < 12) return '${months}mo ago';

    final years = (diff.inDays / 365).floor();
    return '${years}y ago';
  }
}
