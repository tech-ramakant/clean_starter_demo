import 'package:intl/intl.dart';

extension DateTimeExtensions on DateTime {
  /// Format this DateTime into a string using the given [format].
  String toFormattedString(String format) {
    return DateFormat(format).format(this);
  }
}
