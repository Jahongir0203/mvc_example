import 'package:flutter/material.dart';
import 'package:mvc_example/theme/colors.dart';

abstract class AppTheme {
  AppTheme._();

  static ThemeData theme(Brightness brightness) {
    final colors = AppColors.withBrightness(brightness);
    return ThemeData(
      scaffoldBackgroundColor: colors.scaffoldBackground,
      colorScheme: ColorScheme(
        brightness: brightness,
        primary: colors.primary,
        onPrimary: colors.onPrimary,
        secondary: colors.secondary,
        onSecondary: colors.onSecondary,
        error: colors.error,
        onError: colors.onError,
        surface: colors.surface,
        onSurface: colors.onSurface,
      ),
    );
  }
}
