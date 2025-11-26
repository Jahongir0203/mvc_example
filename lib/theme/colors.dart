import 'package:flutter/material.dart';
import 'package:mvc_example/extensions/color_extensions.dart';
import 'package:mvc_example/router/app_router.dart';

class AppColors {
  static const AppColorScheme light = LightColorScheme._();
  static const AppColorScheme dark = DarkColorScheme._();

  static AppColorScheme of(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark ? dark : light;
  }

  static AppColorScheme withBrightness(Brightness brightness) {
    return brightness == Brightness.dark ? dark : light;
  }

  static AppColorScheme withoutContext() {
    final context = router.navigatorKey.currentState!.context;
    return Theme.of(context).brightness == Brightness.dark ? dark : light;
  }
}

mixin AppColorScheme {
  Color get scaffoldBackground;

  Color get surface;

  Color get primary;

  Color get secondary;

  Color get error;

  Color get onSurface;

  Color get onSecondary;

  Color get onSurfaceDark;

  Color get onPrimary;

  Color get onError;
}

class DarkColorScheme implements AppColorScheme {
  const DarkColorScheme._();

  @override
  Color get error => Color(0xFFFF4949);

  @override
  Color get onError => Color(0xFF000000);

  @override
  Color get onPrimary => Color(0xFFFFFFFF);

  @override
  Color get onSurface => Color(0xFFFFFFFF);

  @override
  Color get onSurfaceDark => Color(0xFFFFFFFF).newWithOpacity(.47);

  @override
  Color get onSecondary => Color(0xFFFFFFFF).newWithOpacity(.87);

  @override
  Color get primary => Color(0xFF8875FF);

  @override
  Color get secondary => Color(0xFF363636);

  @override
  Color get surface => Color(0xFF000000);

  @override
  Color get scaffoldBackground => Color(0xFF000000);
}

class LightColorScheme implements AppColorScheme {
  const LightColorScheme._();

  @override
  Color get error => const Color(0xFFFF4949);

  @override
  Color get onError => const Color(0xFFFFFFFF);

  @override
  Color get onPrimary => const Color(0xFFFFFFFF);

  @override
  Color get onSurface => const Color(0xFF000000);

  @override
  Color get onSurfaceDark => const Color(0xFF000000).newWithOpacity(.47);

  @override
  Color get onSecondary => const Color(0xFF000000).newWithOpacity(.87);

  @override
  Color get primary => const Color(0xFF8875FF);

  @override
  Color get secondary => const Color(0xFFF2F2F2);

  @override
  Color get surface => const Color(0xFFFFFFFF);

  @override
  Color get scaffoldBackground => Color(0xFFFFFFFF);
}
