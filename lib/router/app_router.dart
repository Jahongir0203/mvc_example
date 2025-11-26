import 'package:auto_route/auto_route.dart';
import 'package:mvc_example/router/app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: SplashView.page, initial: true),
  ];
}

final router = AppRouter();
