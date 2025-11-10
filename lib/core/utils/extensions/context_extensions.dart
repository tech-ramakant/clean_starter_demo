import 'package:flutter/material.dart';

extension ContextSnackBarExtension on BuildContext {

  /// Shows a snack bar with optional [color] and [duration].
  void showColoredSnackBar(
      String message, {
        Color? color,
        Duration duration = const Duration(seconds: 2),
      }) {
    ScaffoldMessenger.of(this)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: color,
          duration: duration,
        ),
      );
  }
}
