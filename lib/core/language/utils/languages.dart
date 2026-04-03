import 'package:flutter/material.dart';
import 'package:reckit_flutter_task/core/theme/utils/typography.dart';

//language code // language model
final appLanguages = <String, Language>{
  'en': Language(
    locale: const Locale('en', 'US'),
    languageName: 'English',
    subtitle: 'Change app language to English',
    fontFamily: FontSizes.familyEnglish,
  ),
  'ar': Language(
    locale: const Locale('ar', 'SA'),
    languageName: 'عربي',
    subtitle: 'تغيير لغة التطبيق إلى العربية',
    fontFamily: FontSizes.familyArabic,
  ),
};

class Language {
  final Locale locale;
  final String languageName;
  final String? subtitle;
  final String? countryName;
  final String fontFamily;

  Language({
    required this.locale,
    required this.languageName,
    required this.fontFamily,
    this.subtitle,
    this.countryName,
  });
}
