import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';

extension ThemeExtensions on ThemeData {
  /// Returns the app's dark theme with custom styles.
  ThemeData get appDarkTheme {
    OutlineInputBorder border([Color color = AppColors.borderColor]) =>
        OutlineInputBorder(
          borderSide: BorderSide(color: color, width: 3),
          borderRadius: BorderRadius.circular(10),
        );

    return ThemeData.dark().copyWith(
      scaffoldBackgroundColor: AppColors.bgColor,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.bgColor,
      ),
      chipTheme: const ChipThemeData(
        color: MaterialStatePropertyAll(AppColors.bgColor),
        side: BorderSide.none,
      ),
      inputDecorationTheme: InputDecorationTheme(
        contentPadding: const EdgeInsets.all(27),
        border: border(),
        enabledBorder: border(),
        focusedBorder: border(AppColors.gradient2),
        errorBorder: border(AppColors.errorColor),
      ),
    );
  }
}
