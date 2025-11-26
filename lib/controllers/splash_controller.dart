import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:mvc_example/router/app_router.dart';
import 'package:mvc_example/router/app_router.gr.dart';
import 'package:mvc_example/services/cache/secure_cache.dart';

@injectable
class SplashController extends ChangeNotifier {
  final SecureCache _secureCache;

  SplashController(this._secureCache);

  Future<void> init() async {
    print('asdasdasdasdsa');
    await Future.delayed(Duration(seconds: 2));
    final token = await _secureCache.getToken();
    print('$token');

    if (token.isNotEmpty) {
      router.pushAll([const MainViewRoute()]);
    } else {
      router.pushAll([const OnboardingViewRoute()]);
    }
  }
}
