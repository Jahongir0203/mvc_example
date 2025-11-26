import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:injectable/injectable.dart';
import 'package:mvc_example/router/app_router.dart';
import 'package:mvc_example/services/cache/app_cache.dart';

@injectable
class LocaleController extends ChangeNotifier {
  final AppCache _appCache;
  Locale locale = Locale('en');

  LocaleController(this._appCache);

  Future<void> init(List<Locale> locales) async {
    final savedLocale = await _appCache.locale;
    if (savedLocale.isEmpty) {
      locale = locales.first;
      await _appCache.setLocale(locales.first.languageCode);
    } else {
      locale = Locale(savedLocale);
    }

    notifyListeners();
  }

  Future<void> change(String value) async {
    locale = Locale(value);
    await router.navigatorKey.currentState?.context.setLocale(Locale(value));
    await _appCache.setLocale(value);
    notifyListeners();
  }
}
