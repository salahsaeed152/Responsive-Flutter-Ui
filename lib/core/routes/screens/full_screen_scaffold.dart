import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:reckit_flutter_task/core/theme/utils/app_theme.dart';
import 'package:reckit_flutter_task/widgets/app_bar/status_bar_spacer.dart';

import '../../helper/theme_helper.dart';
import '../../providers/device_info_providers.dart';
import '../../utils/riverpod_framework.dart';

class FullScreenScaffold extends ConsumerStatefulWidget {
  const FullScreenScaffold({
    required this.body,
    this.hasStatusBarSpace = false,
    this.statusBarColor,
    this.darkOverlays,
    this.setOlderAndroidImmersiveMode = false,
    super.key,
  });

  final Widget body;
  final bool hasStatusBarSpace;
  final Color? statusBarColor;
  final bool? darkOverlays;
  final bool setOlderAndroidImmersiveMode;

  @override
  ConsumerState<FullScreenScaffold> createState() => _FullScreenScaffoldState();
}

class _FullScreenScaffoldState extends ConsumerState<FullScreenScaffold> {
  late final bool supportsEdgeToEdge;

  @override
  void initState() {
    super.initState();
    supportsEdgeToEdge = ref.read(androidDeviceInfoProvider).supportsEdgeToEdge;
    if (!supportsEdgeToEdge && widget.setOlderAndroidImmersiveMode) {
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);
    }
  }

  @override
  void dispose() {
    if (!supportsEdgeToEdge && widget.setOlderAndroidImmersiveMode) {
      SystemChrome.setEnabledSystemUIMode(
        SystemUiMode.manual,
        overlays: SystemUiOverlay.values,
      );
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // final currentTheme = ref.watch(currentAppThemeModeProvider);
    const currentTheme = AppThemeMode.light;
    return Scaffold(
      appBar: widget.hasStatusBarSpace
          ? StatusBarSpacer(statusBarColor: widget.statusBarColor)
          : null,
      body: AnnotatedRegion(
        value: getFullScreenOverlayStyle(
          context,
          darkOverlays:
              widget.darkOverlays ?? currentTheme == AppThemeMode.light,
          supportsEdgeToEdge: supportsEdgeToEdge,
        ),
        child: widget.body,
      ),
    );
  }
}
