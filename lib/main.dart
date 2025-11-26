import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:mvc_example/controllers/locale_controller.dart';
import 'package:mvc_example/controllers/splash_controller.dart';
import 'package:mvc_example/controllers/theme_controller.dart';
import 'package:mvc_example/router/app_router.dart';
import 'package:mvc_example/services/cache/app_cache.dart';
import 'package:mvc_example/theme/theme.dart';
import 'package:mvc_example/widgets/app.dart';
import 'package:provider/provider.dart';

import 'di/di.dart';

void main() async {
  await setUpConfigs();
  await configureDependencies();

  runApp(
    App(
      localesPath: 'assets/tr',
      supportedLocales: const [Locale('en'), Locale('ru'), Locale('uz')],
      builder: (supportedLocales) => MultiProvider(
        providers: [
          ChangeNotifierProvider(
            create: (context) => sl<LocaleController>()..init(supportedLocales),
          ),
          ChangeNotifierProvider(create: (_) => sl<ThemeController>()..init()),
          ChangeNotifierProvider(create: (context) => sl<SplashController>()),
        ],
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeController>().themeMode;
    final locale = context.watch<LocaleController>().locale;
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: "To Do",
      supportedLocales: context.supportedLocales,
      locale: locale,
      localizationsDelegates: context.localizationDelegates,
      theme: AppTheme.theme(Brightness.light),
      darkTheme: AppTheme.theme(Brightness.dark),
      themeMode: ThemeMode.dark,
      //themeMode: theme,
      routerConfig: router.config(),
    );
  }
}
