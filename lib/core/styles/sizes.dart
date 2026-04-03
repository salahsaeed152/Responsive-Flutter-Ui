import 'package:flutter/material.dart';
import 'package:reckit_flutter_task/core/extensions/ctx_extension.dart';

abstract class Sizes {
  static final double statusBarHeight = MediaQueryData.fromView(
    WidgetsBinding.instance.platformDispatcher.views.single,
  ).padding.top;

  static final double homeIndicatorHeight = MediaQueryData.fromView(
    WidgetsBinding.instance.platformDispatcher.views.single,
  ).viewPadding.bottom;

  static const zero = 0.0;
  static const s1 = 1.0;
  static const s2 = 2.0;
  static const s4 = 4.0;
  static const s6 = 6.0;
  static const s7 = 7.0;
  static const s8 = 8.0;
  static const s10 = 10.0;
  static const s12 = 12.0;
  static const s14 = 14.0;
  static const s16 = 16.0;
  static const s18 = 18.0;
  static const s20 = 20.0;
  static const s22 = 22.0;
  static const s24 = 24.0;
  static const s28 = 28.0;
  static const s30 = 30.0;
  static const s32 = 32.0;
  static const s36 = 36.0;
  static const s40 = 40.0;
  static const s44 = 44.0;
  static const s48 = 48.0;
  static const s50 = 50.0;
  static const s60 = 60.0;
  static const s64 = 64.0;
  static const s70 = 70.0;
  static const s80 = 80.0;
  static const s90 = 90.0;
  static const s100 = 100.0;
  static const s120 = 120.0;

  static const fieldSpace = 16.0;
  static const buttonSpace = 12.0;
  static const horizontal = 16.0;
  static const vertical = 24.0;
  static const iconSpace = 8.0;

  static const borderRadius = 24.0;
  static const borderRadiusCircular = 32.0;
  static const button = 50.0;

  static const icon = 24.0;
  static const iconMedium = 50.0;
  static const lottieSize = 200.0;

  static const svg = 20.0;
  static const tabBar = 55.0;
  static const appbar = 100.0;
  static const homeAppbar = 200.0;

  static const percent40 = 0.40;

  static double brandHeight(BuildContext context) => context.height * 0.15;
  static double brandWidth(BuildContext context) => context.width * 0.75;

  static const divider = 1.0;

  /// Font Sizes
  /// You can use these directly if you need, but usually there should be a predefined style in TextStyles
  static const double font28 = 28;
  static const double font24 = 24;
  static const double font22 = 22;
  static const double font20 = 20;
  static const double font18 = 18;
  static const double font16 = 16;
  static const double font15 = 15;
  static const double font14 = 14;
  static const double font13 = 13;
  static const double font12 = 12;
  static const double font11 = 11;
  static const double font10 = 10;
  static const double font8_5 = 8.5;
  static const double font7 = 7;

  // Icon Sizes
  static const double icon24 = 24;
  static const double icon16 = 16;
  static const double icon8 = 8;

  // Screen Padding
  static const double screenPaddingV20 = 20;
  static const double screenPaddingV16 = 16;
  static const double screenPaddingH36 = 36;
  static const double screenPaddingH28 = 28;

  // Widget Margin
  static const double marginV40 = 40;
  static const double marginV32 = 32;
  static const double marginV28 = 28;
  static const double marginV24 = 24;
  static const double marginV20 = 20;
  static const double marginV16 = 16;
  static const double marginV12 = 12;
  static const double marginV8 = 8;
  static const double marginV6 = 6;
  static const double marginV2 = 2;
  static const double marginH28 = 28;
  static const double marginH20 = 20;
  static const double marginH16 = 16;
  static const double marginH12 = 12;
  static const double marginH8 = 8;
  static const double marginH6 = 6;
  static const double marginH4 = 4;

  // Button
  static const double buttonPaddingV14 = 14;
  static const double buttonPaddingV12 = 12;
  static const double buttonPaddingH80 = 80;
  static const double buttonPaddingH34 = 34;
  static const double buttonPaddingH24 = 24;
  static const double buttonR24 = 24;
  static const double buttonR4 = 4;

  // Dialog
  static const double dialogWidth280 = 280;
  static const double dialogR20 = 20;
  static const double dialogR6 = 4;
  static const double dialogPaddingV28 = 28;
  static const double dialogPaddingV20 = 20;
  static const double dialogPaddingH20 = 20;

  // Image
  static const double imageR28 = 28;

  // HomeShell
  static const double appBarHeight56 = 56;
  static const double appBarLeadingWidth = 68;
  static const double appBarElevation = 0;
  static const double drawerWidth240 = 240;
  static const double drawerPaddingV88 = 88;
  static const double drawerPaddingH28 = 28;
  static const double navBarHeight60 = 60;
  static const double navBarIconR22 = 22;
  static const double navBarElevation = 4;
}
