import 'package:flutter/material.dart';
import 'package:mvc_example/theme/colors.dart';

extension AppThemeExtension on BuildContext {
  ThemeData get theme => Theme.of(this);

  AppColorScheme get appColors => AppColors.of(this);

  bool get isDark => Theme.brightnessOf(this) == Brightness.dark;
}
