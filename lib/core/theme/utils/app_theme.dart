import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:reckit_flutter_task/core/extensions/ctx_extension.dart';
import 'package:reckit_flutter_task/core/styles/sizes.dart';
import 'package:reckit_flutter_task/core/theme/utils/typography.dart';

import 'app_colors.dart';

enum AppThemeMode {
  light,
  dark;

  const AppThemeMode();

  SystemUiOverlayStyle overlayStyle({
    required Color statusBarColor,
    required bool supportsEdgeToEdge,
    required Color systemNavBarColor,
    required Color olderAndroidSystemNavBarColor,
  }) {
    return _baseOverlayStyle.copyWith(
      //For Android
      statusBarColor: statusBarColor,
      // Not using transparent color for old android_old versions to avoid hidden navigation bar icons:
      // https://github.com/flutter/flutter/issues/105716
      systemNavigationBarColor: supportsEdgeToEdge
          ? systemNavBarColor
          : olderAndroidSystemNavBarColor,
      systemNavigationBarDividerColor: systemNavBarColor,
      // Fixes navigation bar can't be transparent:
      // https://github.com/flutter/flutter/issues/119465#issuecomment-1518007538
      systemNavigationBarContrastEnforced: false,
    );
  }

  SystemUiOverlayStyle get _baseOverlayStyle {
    return switch (this) {
      AppThemeMode.light => SystemUiOverlayStyle.dark.copyWith(
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      AppThemeMode.dark => SystemUiOverlayStyle.light.copyWith(
        systemNavigationBarIconBrightness: Brightness.light,
      ),
    };
  }
}

ThemeData appTheme(BuildContext context) => ThemeData(
  scaffoldBackgroundColor: Colors.white,
  textTheme: customTextTheme,
  primaryColor: MyAppColors.primary,
  canvasColor: Colors.white,
  colorScheme: MyAppColors.colorScheme,
  cardColor: Colors.white,
  appBarTheme: AppBarTheme(
    centerTitle: true,
    backgroundColor: Colors.white,
    titleTextStyle: TextStyle(
      fontSize: context.isTablet ? FontSizes.f14 : FontSizes.f18,
      fontWeight: context.isTablet ? FontWeight.w500 : FontWeight.w700,
    ),
    surfaceTintColor: Colors.transparent,
    elevation: 0.0,
    systemOverlayStyle: systemUIOverlayStyle,
  ),
  drawerTheme: const DrawerThemeData(
    backgroundColor: MyAppColors.platinum,
    surfaceTintColor: Colors.transparent,
  ),
  inputDecorationTheme: InputDecorationTheme(
    hintStyle: AppTextStyle.labelLarge.copyWith(
      color: MyAppColors.grey,
      fontSize: Sizes.font13,
    ),
    labelStyle: AppTextStyle.labelLarge.copyWith(fontSize: Sizes.font13),
    border: _customInputBorder,
    enabledBorder: _customInputBorder,
    focusedBorder: _customInputBorder,
    disabledBorder: _customInputBorder,
    outlineBorder: const BorderSide(color: MyAppColors.grey),
    fillColor: Colors.white,
    prefixIconColor: MyAppColors.diamond,
    suffixIconColor: MyAppColors.diamond,
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(Sizes.s30.r),
      borderSide: const BorderSide(color: Colors.redAccent),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(Sizes.s30.r),
      borderSide: const BorderSide(color: Colors.redAccent),
    ),
  ),
  dividerColor: MyAppColors.grey,
  dividerTheme: const DividerThemeData(
    color: MyAppColors.greyLight,
    thickness: 0.5,
  ),
  dialogTheme: const DialogThemeData(backgroundColor: Colors.white),
  bottomAppBarTheme: const BottomAppBarThemeData(
    padding: EdgeInsets.zero,
    color: Colors.white,
    elevation: 2,
    shadowColor: Colors.black,
    surfaceTintColor: Colors.white,
  ),
  dropdownMenuTheme: DropdownMenuThemeData(
    inputDecorationTheme: InputDecorationTheme(
      hintStyle: AppTextStyle.labelLarge.copyWith(
        color: MyAppColors.grey,
        fontSize: Sizes.font13,
      ),
      labelStyle: AppTextStyle.labelLarge.copyWith(fontSize: Sizes.font13),
      border: _customInputBorder,
      enabledBorder: _customInputBorder,
      focusedBorder: _customInputBorder,
      disabledBorder: _customInputBorder,
      outlineBorder: const BorderSide(color: MyAppColors.grey),
      fillColor: Colors.white,
      prefixIconColor: MyAppColors.diamond,
      suffixIconColor: MyAppColors.diamond,
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(Sizes.s30.r),
        borderSide: const BorderSide(color: Colors.redAccent),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(Sizes.s30.r),
        borderSide: const BorderSide(color: Colors.redAccent),
      ),
    ),
  ),
  datePickerTheme: DatePickerThemeData(
    backgroundColor: Colors.white,
    surfaceTintColor: Colors.white,
    headerBackgroundColor: MyAppColors.primary,
    headerForegroundColor: Colors.white,
    // dayForegroundColor: WidgetStateProperty.all(MyAppColors.white),
    dayOverlayColor: WidgetStateProperty.all(MyAppColors.primary),
    // dayBackgroundColor: WidgetStateProperty.all(MyAppColors.white),
    // todayForegroundColor: WidgetStateProperty.all(Colors.white),
    // todayBackgroundColor: WidgetStateProperty.all(MyAppColors.primary),
    cancelButtonStyle: ButtonStyle(
      textStyle: WidgetStateProperty.all(
        context.isTablet ? AppTextStyle.labelSmall : AppTextStyle.bodyMedium,
      ),
    ),
    confirmButtonStyle: ButtonStyle(
      textStyle: WidgetStateProperty.all(
        context.isTablet ? AppTextStyle.labelSmall : AppTextStyle.bodyMedium,
      ),
    ),

    dayStyle: context.isTablet
        ? AppTextStyle.labelSmall
        : AppTextStyle.labelLarge,
    headerHelpStyle: context.isTablet
        ? AppTextStyle.bodyMedium
        : AppTextStyle.bodyLarge,
    toggleButtonTextStyle: context.isTablet
        ? AppTextStyle.bodySmall
        : AppTextStyle.bodyLarge,
    weekdayStyle: context.isTablet
        ? AppTextStyle.labelMedium
        : AppTextStyle.bodyMedium,

    // shape: RoundedRectangleBorder(
    //   borderRadius: BorderRadius.circular(Sizes.s20.r),
    // ),

    // rangeSelectionBackgroundColor: MyAppColors.primary.withValues(alpha: 0.25),
    // rangeSelectionOverlayColor: WidgetStateProperty.all(
    //   MyAppColors.primary.withValues(alpha: 0.25),
    // ),
  ),
);

ThemeData getThemeData(String fontFamily, BuildContext context) {
  return appTheme(context).copyWith(
    textTheme: appTheme(context).textTheme.apply(fontFamily: fontFamily),
  );
}

SystemUiOverlayStyle get systemUIOverlayStyle {
  return const SystemUiOverlayStyle(
    statusBarBrightness: Brightness.dark,
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
    systemNavigationBarColor: Colors.transparent,
    systemNavigationBarIconBrightness: Brightness.dark,
  );
}

OutlineInputBorder get _customInputBorder {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(Sizes.s30.r),
    borderSide: const BorderSide(color: MyAppColors.grey),
  );
}
