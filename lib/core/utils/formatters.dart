import 'package:intl/intl.dart';

abstract final class Formatters {
  static final _inr = NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 0);
  static final _inrPrecise = NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 2);

  /// ₹2,500
  static String currency(num v, {bool precise = false}) =>
      (precise ? _inrPrecise : _inr).format(v);

  /// ₹2,500 – ₹3,500
  static String budgetRange(num min, num max) => '${currency(min)} – ${currency(max)}';

  /// "12m ago", "3h ago", "2d ago"
  static String timeAgo(DateTime t, {DateTime? now}) {
    final d = (now ?? DateTime.now()).difference(t);
    if (d.inMinutes < 1) return 'just now';
    if (d.inMinutes < 60) return '${d.inMinutes}m ago';
    if (d.inHours < 24) return '${d.inHours}h ago';
    return '${d.inDays}d ago';
  }

  /// "26 Nov, 12:30 PM"
  static String dateTime(DateTime t) => DateFormat('d MMM, h:mm a').format(t);

  /// HDFC Bank • ****6184
  static String maskAccount(String acc) =>
      acc.length <= 4 ? acc : '****${acc.substring(acc.length - 4)}';

  static String distance(double km) =>
      km < 1 ? '${(km * 1000).round()} m away' : '${km.toStringAsFixed(1)} km away';
}
