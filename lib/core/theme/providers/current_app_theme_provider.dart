import 'package:flutter/material.dart';

import '../../helper/theme_helper.dart';
import '../../utils/riverpod_framework.dart';
import '../utils/app_theme.dart';
import 'app_theme_provider.dart';

part 'current_app_theme_provider.g.dart';

@Riverpod(keepAlive: true)
class PlatformBrightness extends _$PlatformBrightness {
  @override
  Brightness build() =>
      WidgetsBinding.instance.platformDispatcher.platformBrightness;

  void toggle() => update((state) {
    return state == Brightness.dark ? Brightness.light : Brightness.dark;
  });

  void update(Brightness Function(Brightness state) cb) => state = cb(state);
}

@Riverpod(keepAlive: true)
AppThemeMode currentAppThemeMode(Ref ref) {
  final theme = ref.watch(
    appThemeControllerProvider.select((data) => data.asData?.value),
  );
  final platformBrightness = ref.watch(platformBrightnessProvider);
  return theme ?? getSystemTheme(platformBrightness);
}
