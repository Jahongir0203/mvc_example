import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:mvc_example/services/cache/app_cache.dart';

@injectable
class ThemeController extends ChangeNotifier {
  final AppCache _appCache;
  ThemeMode themeMode = ThemeMode.system;

  ThemeController(this._appCache);

  void init() {
    final value =
        ThemeMode.values.where((e) => e.name == _appCache.theme).firstOrNull ??
        ThemeMode.system;
    themeMode = value;
    notifyListeners();
  }

  void changeTheme(ThemeMode theme) {
    themeMode = theme;
    notifyListeners();
  }

  void toggleTheme() {
    final theme = themeMode == ThemeMode.light
        ? ThemeMode.dark
        : ThemeMode.light;

    themeMode = theme;
    notifyListeners();
  }
}
