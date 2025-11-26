// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../controllers/locale_controller.dart' as _i345;
import '../controllers/splash_controller.dart' as _i539;
import '../controllers/theme_controller.dart' as _i878;
import '../services/cache/app_cache.dart' as _i836;
import '../services/cache/cache_service.dart' as _i893;
import '../services/cache/secure_cache.dart' as _i32;
import '../services/di_module.dart' as _i793;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final dIModule = _$DIModule();
    await gh.singletonAsync<_i893.CacheService>(() {
      final i = _i893.CacheService();
      return i.init().then((_) => i);
    }, preResolve: true);
    gh.singleton<_i558.FlutterSecureStorage>(() => dIModule.secureStorage);
    gh.factory<_i836.AppCache>(() => _i836.AppCache(gh<_i893.CacheService>()));
    gh.factory<_i345.LocaleController>(
      () => _i345.LocaleController(gh<_i836.AppCache>()),
    );
    gh.factory<_i878.ThemeController>(
      () => _i878.ThemeController(gh<_i836.AppCache>()),
    );
    gh.singleton<_i32.SecureCache>(
      () => _i32.SecureCache(
        gh<_i893.CacheService>(),
        gh<_i558.FlutterSecureStorage>(),
      ),
    );
    gh.factory<_i539.SplashController>(
      () => _i539.SplashController(gh<_i32.SecureCache>()),
    );
    return this;
  }
}

class _$DIModule extends _i793.DIModule {}
