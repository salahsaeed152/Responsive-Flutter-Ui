import 'package:devicelocale/devicelocale.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:reckit_flutter_task/core/language/utils/languages.dart';
import 'package:reckit_flutter_task/core/storage/storage_service.dart';

final languageProvider = AsyncNotifierProvider<LanguageNotifier, Language>(
  LanguageNotifier.new,
);

class LanguageNotifier extends AsyncNotifier<Language> {
  final StorageService _storageService = StorageService();

  @override
  Future<Language> build() async {
    final stored = await getInitialLocale();
    return stored;
  }

  final Locale _locale = appLanguages['en']!.locale;

  Locale get getLocale => _locale;

  bool get isArabic => _locale.languageCode == 'ar';

  Future<void> changeAppLanguage(String languageCode) async {
    try {
      final newLocale = appLanguages[languageCode.trim().toLowerCase()]!;
      await _storageService.saveLanguage(newLocale.locale.languageCode);
      state = AsyncData(newLocale);
    } catch (e, stackTrace) {
      debugPrint('Failed to change language: $e\n$stackTrace');
    }
  }

  Future<Language> getInitialLocale() async {
    final locale = await _getLocaleFromStorage();
    return locale ?? await _getDeviceLocale();
  }

  Future<Language?> _getLocaleFromStorage() async {
    final localeName = await _storageService.getLanguageCode();
    if (localeName != null) {
      return appLanguages[localeName.trim().toLowerCase()];
    }
    return null;
  }

  Future<Language> _getDeviceLocale() async {
    try {
      final deviceLocale = await Devicelocale.currentLocale;
      if (deviceLocale != null) {
        final parts = deviceLocale.split(RegExp(r'[-_]'));
        final languageCode = parts.first.toLowerCase();
        final language = appLanguages[languageCode];
        if (language != null) {
          return language;
        }
      }
    } catch (e, stackTrace) {
      debugPrint('Error getting device locale: $e\n$stackTrace');
    }
    return appLanguages['en']!;
  }
}
