import 'package:hive_ce/hive.dart';
import 'package:injectable/injectable.dart';
import 'package:mvc_example/services/cache/cache_service.dart';

@injectable
class AppCache {
  final CacheService _cacheService;
  late final Box _box;

  AppCache(this._cacheService) {
    _box = _cacheService.appBox;
  }

  String get locale => _box.get('locale', defaultValue: '');

  String get theme => _box.get('theme', defaultValue: '');

  Future<void> setTheme(String theme) async => _box.put("theme", theme);

  Future<void> setLocale(String locale) async => _box.put("locale", locale);
}
