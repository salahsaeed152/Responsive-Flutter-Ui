import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract class FontSizes {
  static const f32 = 32.0;
  static const f24 = 24.0;
  static const f22 = 22.0;
  static const f20 = 20.0;
  static const f18 = 18.0;
  static const f16 = 16.0;
  static const f14 = 14.0;
  static const f13 = 13.0;
  static const f12 = 12.0;
  static const f11 = 11.0;
  static const f10 = 10.0;
  static const f9 = 9.0;
  static const f8_5 = 8.5;
  static const f7 = 7.0;

  static const String familyEnglish = 'TT-Interphases';
  static const String familyArabic = 'Tajawal';

  static const FontWeight fontWeightBlack = FontWeight.w900;
  static const FontWeight fontWeightExtraBold = FontWeight.w800;
  static const FontWeight fontWeightBold = FontWeight.w700;
  static const FontWeight fontWeightSemiBold = FontWeight.w600;
  static const FontWeight fontWeightMedium = FontWeight.w500;
  static const FontWeight fontWeightNormal = FontWeight.w400;
  static const FontWeight fontWeightLight = FontWeight.w300;
  static const FontWeight fontWeightExtraLight = FontWeight.w200;
  static const FontWeight fontWeightThin = FontWeight.w100;
}

abstract class AppTextStyle {
  static const headlineLarge = TextStyle(
    fontSize: FontSizes.f24,
    fontWeight: FontWeight.w700,
    color: MyAppColors.diamond,
  );
  static const headlineMedium = TextStyle(
    fontSize: FontSizes.f22,
    fontWeight: FontWeight.w700,
    color: MyAppColors.diamond,
  );
  static const headlineSmall = TextStyle(
    fontSize: FontSizes.f20,
    fontWeight: FontWeight.w700,
    color: MyAppColors.diamond,
  );

  static const titleLarge = TextStyle(
    fontSize: FontSizes.f18,
    fontWeight: FontWeight.w600,
    color: MyAppColors.diamond,
  );
  static const titleMedium = TextStyle(
    fontSize: FontSizes.f16,
    fontWeight: FontWeight.w600,
    color: MyAppColors.diamond,
  );
  static const titleSmall = TextStyle(
    fontSize: FontSizes.f11,
    fontWeight: FontWeight.w600,
    color: MyAppColors.diamond,
  );

  static const bodyLarge = TextStyle(
    fontSize: FontSizes.f13,
    fontWeight: FontWeight.w500,
    color: MyAppColors.diamond,
  );
  static const bodyMedium = TextStyle(
    fontSize: FontSizes.f11,
    fontWeight: FontWeight.w500,
    color: MyAppColors.diamond,
  );
  static const bodySmall = TextStyle(
    fontSize: FontSizes.f10,
    fontWeight: FontWeight.w500,
    color: MyAppColors.diamond,
  );

  static const labelLarge = TextStyle(
    fontSize: FontSizes.f11,
    fontWeight: FontWeight.w400,
    color: MyAppColors.diamond,
  );
  static const labelMedium = TextStyle(
    fontSize: FontSizes.f8_5,
    fontWeight: FontWeight.w400,
    color: MyAppColors.diamond,
  );
  static const labelSmall = TextStyle(
    fontSize: FontSizes.f7,
    fontWeight: FontWeight.w400,
    color: MyAppColors.diamond,
  );

  static const button = TextStyle(
    fontSize: FontSizes.f12,
    fontWeight: FontWeight.w500,
    color: MyAppColors.diamond,
  );

  static TextStyle subHeadline = const TextStyle(
    fontSize: FontSizes.f14,
    fontWeight: FontWeight.w500,
    color: MyAppColors.diamond,
  );

  static TextStyle caption = const TextStyle(
    fontSize: FontSizes.f12,
    fontWeight: FontWeight.w400,
    color: MyAppColors.diamond,
  );
}

const customTextTheme = TextTheme(
  titleLarge: AppTextStyle.titleLarge,
  titleMedium: AppTextStyle.titleMedium,
  titleSmall: AppTextStyle.titleSmall,
  labelLarge: AppTextStyle.labelLarge,
  labelMedium: AppTextStyle.labelMedium,
  labelSmall: AppTextStyle.labelSmall,
  bodyLarge: AppTextStyle.bodyLarge,
  bodyMedium: AppTextStyle.bodyMedium,
  bodySmall: AppTextStyle.bodySmall,
);
