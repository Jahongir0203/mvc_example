import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive_ce/hive.dart';
import 'package:injectable/injectable.dart';
import 'package:mvc_example/services/cache/cache_service.dart';

@singleton
class SecureCache {
  final CacheService _cacheService;
  final FlutterSecureStorage _flutterSecureStorage;
  late final Box _box;
  var _token = '';

  SecureCache(this._cacheService, this._flutterSecureStorage) {
    _box = _cacheService.secureBox;
  }

  Future<String> getToken() async {
    if (_token.isNotEmpty) return _token;
    if (await _box.get('has_token', defaultValue: false)) {
      _token = await _flutterSecureStorage.read(key: 'token') ?? '';
    }
    return _token;
  }

  Future<void> setToken(String token) async {
    await _box.put('has_token', true);
    await _flutterSecureStorage.write(key: "token", value: token);
    _token = token;
  }

  Future<void> clear() async {
    await _box.clear();
    await _flutterSecureStorage.deleteAll();
    _token = '';
  }
}
