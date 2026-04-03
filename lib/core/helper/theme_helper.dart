import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:reckit_flutter_task/core/theme/utils/app_theme.dart';

bool isDarkMode([Brightness? platformBrightness]) {
  final brightness =
      // ignore: deprecated_member_use
      platformBrightness ?? SchedulerBinding.instance.window.platformBrightness;
  return brightness == Brightness.dark;
}

AppThemeMode getSystemTheme([Brightness? platformBrightness]) {
  final isDark = isDarkMode(platformBrightness);
  return isDark ? AppThemeMode.dark : AppThemeMode.light;
}

SystemUiOverlayStyle getFullScreenOverlayStyle(
  BuildContext context, {
  required bool darkOverlays,
  required bool supportsEdgeToEdge,
}) {
  final (themeMode, olderAndroidSystemNavBarColor) = darkOverlays
      ? (AppThemeMode.light, Theme.of(context).colorScheme.surface)
      : (AppThemeMode.dark, Theme.of(context).colorScheme.surface);

  return themeMode.overlayStyle(
    statusBarColor: Colors.transparent,
    supportsEdgeToEdge: supportsEdgeToEdge,
    systemNavBarColor: Colors.transparent,
    olderAndroidSystemNavBarColor: olderAndroidSystemNavBarColor,
  );
}
