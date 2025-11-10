import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';

extension StringDateExtensions on String {

  /*----------------------------- Logging -------------------------------------*/

  /// Prints this string with a tag prefix.
  void log([String tag = 'LOG']) => debugPrint('[$tag] $this');

  /// Prints this string with a timestamp and optional tag.
  void logWithTime([String tag = 'LOG']) {
    final timestamp = DateTime.now().toIso8601String();
    debugPrint('[$tag][$timestamp] $this');
  }

  /// Prints this string as an INFO-level message.
  void logAsInfo() => debugPrint('[INFO] $this');

  /// Prints this string as a WARNING-level message.
  void logAsWarn() => debugPrint('[WARN] ⚠️ $this');

  /// Prints this string as an ERROR-level message.
  void logAsError() => debugPrint('[ERROR] ❌ $this');

  /*----------------------------- DateTime ------------------------------------*/

  /// Parse this string into a DateTime using [format].
  DateTime? toDateTime(String format) {
    try {
      return DateFormat(format).parse(this);
    } catch (_) {
      return null;
    }
  }

  /// Convert this string date from one format to another.
  String? reformatDate(String fromFormat, String toFormat) {
    try {
      final date = DateFormat(fromFormat).parse(this);
      return DateFormat(toFormat).format(date);
    } catch (_) {
      return null;
    }
  }

}
