import 'package:flutter/foundation.dart';
import 'package:hive_ce/hive.dart';
import 'package:injectable/injectable.dart';
import 'package:path_provider/path_provider.dart';

@singleton
class CacheService {
  late Box _appBox;
  bool _isInitialized = false;

  @PostConstruct(preResolve: true)
  Future<void> init() async {
    final path = kIsWeb ? '/' : (await getTemporaryDirectory()).path;
    Hive.init(path);
    _appBox = await Hive.openBox('app');
    _isInitialized = true;
  }

  Box get appBox => _appBox;

  bool get isInitialized => _isInitialized;
}
