import 'package:reckit_flutter_task/core/config/keys.dart';
import 'package:reckit_flutter_task/core/config/logs.dart';
import 'package:reckit_flutter_task/core/errors/exceptions.dart';
import 'package:reckit_flutter_task/core/storage/cache_helper.dart';
// import 'package:reckit_flutter_task/features/auth/data/models/user.dart';

class StorageService {
  // Singleton pattern
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;

  final CacheHelper _cacheHelper = CacheHelper();

  StorageService._internal() {
    _checkFirstLaunch();
  }

  // Token Storage Methods
  Future<void> saveTokens({
    required String accessToken,
    String? refreshToken,
  }) async {
    await Future.wait([
      _cacheHelper.setDataSecure(AppKeys.accessToken, accessToken),
      if (refreshToken != null)
        _cacheHelper.setDataSecure(AppKeys.refreshToken, refreshToken),
    ]);
  }

  Future<void> clearTokens() async {
    await Future.wait([
      _cacheHelper.removeData(AppKeys.accessToken),
      _cacheHelper.removeData(AppKeys.refreshToken),
    ]);
  }

  Future<String?> getAccessToken() async {
    return _cacheHelper.getDataSecure(AppKeys.accessToken);
  }

  Future<String?> getRefreshToken() async {
    return _cacheHelper.getDataSecure(AppKeys.refreshToken);
  }

  // Future<void> cacheUserData(User? user) async {
  //   if (user != null) {
  //     final jsonString = json.encode(user.toJson());
  //     await _cacheHelper.setDataSecure(AppKeys.userData, jsonString);
  //   }
  // }

  // Future<void> clearUserData() async {
  //   await _cacheHelper.deleteDataSecure(AppKeys.userData);
  // }

  Future<void> saveLanguage(String languageCode) async {
    await _cacheHelper.setData(AppKeys.language, languageCode);
  }

  Future<String?> getLanguageCode() async {
    return await _cacheHelper.getData(AppKeys.language);
  }

  Future<void> saveIsLoggedIn({required bool isLoggedIn}) async {
    await _cacheHelper.setData(AppKeys.isLoggedIn, isLoggedIn);
  }

  Future<bool> getIsLoggedIn() async {
    return await _cacheHelper.getData(AppKeys.isLoggedIn) ?? false;
  }

  Future<bool> clearIsLoggedIn() async {
    return await _cacheHelper.removeData(AppKeys.isLoggedIn);
  }

  Future<void> saveNotificationsPermission(bool value) async {
    await _cacheHelper.setData(AppKeys.notificationsPermission, value);
  }

  Future<bool?> getNotificationsPermission() async {
    return await _cacheHelper.getData(AppKeys.notificationsPermission);
  }

  Future<void> saveNotificationPermissionDeniedDate(String date) async {
    await _cacheHelper.setData(AppKeys.notificationPermissionDeniedDate, date);
  }

  Future<String?> getNotificationPermissionDeniedDate() async {
    return await _cacheHelper.getData(AppKeys.notificationPermissionDeniedDate);
  }

  Future<void> clearAll() async {
    await _cacheHelper.clearAll();
  }

  Future<void> _clearAllSecureData() async {
    try {
      await _cacheHelper.clearAllSecureData();
      await _cacheHelper.setData(AppKeys.firstLaunchKey, false);
    } catch (e) {
      _throwCacheException(e);
    }
  }

  Future<void> _checkFirstLaunch() async {
    final bool isFirstLaunch =
        await _cacheHelper.getData(AppKeys.firstLaunchKey) ?? true;

    logPrint('>>>>>>> checkFirstLaunch: $isFirstLaunch');

    if (isFirstLaunch) {
      await _clearAllSecureData();
    }
  }
}

void _throwCacheException(Object e) {
  logPrint(e.toString());
  throw CacheException(e.toString());
}
