import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:reckit_flutter_task/core/config/logs.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CacheHelper {
  CacheHelper._internal();

  late final SharedPreferences _sharedPreferences;
  static const _secureStorage = FlutterSecureStorage();

  Future<void> init() async {
    try {
      _sharedPreferences = await SharedPreferences.getInstance();
    } catch (e) {
      _logError(e);
    }
  }

  // Singleton pattern
  static final CacheHelper _instance = CacheHelper._internal();
  factory CacheHelper() => _instance;

  Future<void> setDataSecure(String key, String value) async {
    await _secureStorage.write(key: key, value: value);
  }

  Future<String?> getDataSecure(String key) async {
    return await _secureStorage.read(key: key);
  }

  Future<void> deleteDataSecure(String key) async {
    return await _secureStorage.delete(key: key);
  }

  Future<void> setData(String key, dynamic value) async {
    try {
      if (value is String) {
        await _sharedPreferences.setString(key, value);
      } else if (value is bool) {
        await _sharedPreferences.setBool(key, value);
      } else if (value is int) {
        await _sharedPreferences.setInt(key, value);
      } else if (value is double) {
        await _sharedPreferences.setDouble(key, value);
      } else if (value is List<String>) {
        await _sharedPreferences.setStringList(key, value);
      } else {
        throw ArgumentError('Unsupported type: $value');
      }
    } catch (e) {
      _logError(e);
    }
  }

  dynamic getData(String key) {
    try {
      return _sharedPreferences.get(key);
    } catch (e) {
      _logError(e);
      return null;
    }
  }

  Future<void> clearAll() async {
    try {
      await _sharedPreferences.clear();
      // await _secureStorage.deleteAll();
    } catch (e) {
      _logError(e);
    }
  }

  Future<void> clearAllSecureData() async {
    try {
      await _secureStorage.deleteAll();
    } catch (e) {
      _logError(e);
    }
  }

  Future<bool> containsData(String key) async {
    try {
      return _sharedPreferences.containsKey(key);
    } catch (e) {
      _logError(e);
      return false;
    }
  }

  Future<bool> removeData(String key) async {
    try {
      return await _sharedPreferences.remove(key);
    } catch (e) {
      _logError(e);
      return false;
    }
  }
}

void _logError(Object e) {
  logPrint(e.toString());
}
