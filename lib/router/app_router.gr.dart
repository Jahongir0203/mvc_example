// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i4;
import 'package:mvc_example/views/main_view/main_view.dart' as _i1;
import 'package:mvc_example/views/onboarding_view/onboarding_view.dart' as _i2;
import 'package:mvc_example/views/splash_view/splash_view.dart' as _i3;

/// generated route for
/// [_i1.MainView]
class MainViewRoute extends _i4.PageRouteInfo<void> {
  const MainViewRoute({List<_i4.PageRouteInfo>? children})
    : super(MainViewRoute.name, initialChildren: children);

  static const String name = 'MainViewRoute';

  static _i4.PageInfo page = _i4.PageInfo(
    name,
    builder: (data) {
      return const _i1.MainView();
    },
  );
}

/// generated route for
/// [_i2.OnboardingView]
class OnboardingViewRoute extends _i4.PageRouteInfo<void> {
  const OnboardingViewRoute({List<_i4.PageRouteInfo>? children})
    : super(OnboardingViewRoute.name, initialChildren: children);

  static const String name = 'OnboardingViewRoute';

  static _i4.PageInfo page = _i4.PageInfo(
    name,
    builder: (data) {
      return const _i2.OnboardingView();
    },
  );
}

/// generated route for
/// [_i3.SplashView]
class SplashView extends _i4.PageRouteInfo<void> {
  const SplashView({List<_i4.PageRouteInfo>? children})
    : super(SplashView.name, initialChildren: children);

  static const String name = 'SplashView';

  static _i4.PageInfo page = _i4.PageInfo(
    name,
    builder: (data) {
      return const _i3.SplashView();
    },
  );
}
