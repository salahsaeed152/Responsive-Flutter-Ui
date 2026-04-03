// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart' as _svg;
import 'package:vector_graphics/vector_graphics.dart' as _vg;

class $AssetsFontsGen {
  const $AssetsFontsGen();

  /// File path: assets/fonts/MyIcons.ttf
  String get myIcons => 'assets/fonts/MyIcons.ttf';

  /// File path: assets/fonts/OFL-Tajawal.txt
  String get oFLTajawal => 'assets/fonts/OFL-Tajawal.txt';

  /// File path: assets/fonts/OFL.txt
  String get ofl => 'assets/fonts/OFL.txt';

  /// File path: assets/fonts/TT-Interphases-Pro-Trial-Bold.ttf
  String get tTInterphasesProTrialBold =>
      'assets/fonts/TT-Interphases-Pro-Trial-Bold.ttf';

  /// File path: assets/fonts/TT-Interphases-Pro-Trial-ExtraLight.ttf
  String get tTInterphasesProTrialExtraLight =>
      'assets/fonts/TT-Interphases-Pro-Trial-ExtraLight.ttf';

  /// File path: assets/fonts/TT-Interphases-Pro-Trial-Light.ttf
  String get tTInterphasesProTrialLight =>
      'assets/fonts/TT-Interphases-Pro-Trial-Light.ttf';

  /// File path: assets/fonts/TT-Interphases-Pro-Trial-Medium.ttf
  String get tTInterphasesProTrialMedium =>
      'assets/fonts/TT-Interphases-Pro-Trial-Medium.ttf';

  /// File path: assets/fonts/TT-Interphases-Pro-Trial-Regular.ttf
  String get tTInterphasesProTrialRegular =>
      'assets/fonts/TT-Interphases-Pro-Trial-Regular.ttf';

  /// File path: assets/fonts/Tajawal-Bold.ttf
  String get tajawalBold => 'assets/fonts/Tajawal-Bold.ttf';

  /// File path: assets/fonts/Tajawal-ExtraLight.ttf
  String get tajawalExtraLight => 'assets/fonts/Tajawal-ExtraLight.ttf';

  /// File path: assets/fonts/Tajawal-Light.ttf
  String get tajawalLight => 'assets/fonts/Tajawal-Light.ttf';

  /// File path: assets/fonts/Tajawal-Medium.ttf
  String get tajawalMedium => 'assets/fonts/Tajawal-Medium.ttf';

  /// File path: assets/fonts/Tajawal-Regular.ttf
  String get tajawalRegular => 'assets/fonts/Tajawal-Regular.ttf';

  /// List of all assets
  List<String> get values => [
    myIcons,
    oFLTajawal,
    ofl,
    tTInterphasesProTrialBold,
    tTInterphasesProTrialExtraLight,
    tTInterphasesProTrialLight,
    tTInterphasesProTrialMedium,
    tTInterphasesProTrialRegular,
    tajawalBold,
    tajawalExtraLight,
    tajawalLight,
    tajawalMedium,
    tajawalRegular,
  ];
}

class $AssetsPngGen {
  const $AssetsPngGen();

  /// File path: assets/png/app_logo.png
  AssetGenImage get appLogo => const AssetGenImage('assets/png/app_logo.png');

  /// File path: assets/png/user_avatar.png
  AssetGenImage get userAvatar =>
      const AssetGenImage('assets/png/user_avatar.png');

  /// List of all assets
  List<AssetGenImage> get values => [appLogo, userAvatar];
}

class $AssetsSvgGen {
  const $AssetsSvgGen();

  /// File path: assets/svg/calendar.svg
  SvgGenImage get calendar => const SvgGenImage('assets/svg/calendar.svg');

  /// File path: assets/svg/filters.svg
  SvgGenImage get filters => const SvgGenImage('assets/svg/filters.svg');

  /// File path: assets/svg/menu.svg
  SvgGenImage get menu => const SvgGenImage('assets/svg/menu.svg');

  /// File path: assets/svg/more_horizontal.svg
  SvgGenImage get moreHorizontal =>
      const SvgGenImage('assets/svg/more_horizontal.svg');

  /// File path: assets/svg/notification.svg
  SvgGenImage get notification =>
      const SvgGenImage('assets/svg/notification.svg');

  /// File path: assets/svg/plus.svg
  SvgGenImage get plus => const SvgGenImage('assets/svg/plus.svg');

  /// File path: assets/svg/settings.svg
  SvgGenImage get settings => const SvgGenImage('assets/svg/settings.svg');

  /// List of all assets
  List<SvgGenImage> get values => [
    calendar,
    filters,
    menu,
    moreHorizontal,
    notification,
    plus,
    settings,
  ];
}

class Assets {
  const Assets._();

  static const String config = 'assets/config.json';
  static const $AssetsFontsGen fonts = $AssetsFontsGen();
  static const $AssetsPngGen png = $AssetsPngGen();
  static const $AssetsSvgGen svg = $AssetsSvgGen();
  static const String tripsMock = 'assets/trips_mock.json';

  /// List of all assets
  static List<String> get values => [config, tripsMock];
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
    this.animation,
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;
  final AssetGenImageAnimation? animation;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({AssetBundle? bundle, String? package}) {
    return AssetImage(_assetName, bundle: bundle, package: package);
  }

  String get path => _assetName;

  String get keyName => _assetName;
}

class AssetGenImageAnimation {
  const AssetGenImageAnimation({
    required this.isAnimation,
    required this.duration,
    required this.frames,
  });

  final bool isAnimation;
  final Duration duration;
  final int frames;
}

class SvgGenImage {
  const SvgGenImage(this._assetName, {this.size, this.flavors = const {}})
    : _isVecFormat = false;

  const SvgGenImage.vec(this._assetName, {this.size, this.flavors = const {}})
    : _isVecFormat = true;

  final String _assetName;
  final Size? size;
  final Set<String> flavors;
  final bool _isVecFormat;

  _svg.SvgPicture svg({
    Key? key,
    bool matchTextDirection = false,
    AssetBundle? bundle,
    String? package,
    double? width,
    double? height,
    BoxFit fit = BoxFit.contain,
    AlignmentGeometry alignment = Alignment.center,
    bool allowDrawingOutsideViewBox = false,
    WidgetBuilder? placeholderBuilder,
    String? semanticsLabel,
    bool excludeFromSemantics = false,
    _svg.SvgTheme? theme,
    _svg.ColorMapper? colorMapper,
    ColorFilter? colorFilter,
    Clip clipBehavior = Clip.hardEdge,
    @deprecated Color? color,
    @deprecated BlendMode colorBlendMode = BlendMode.srcIn,
    @deprecated bool cacheColorFilter = false,
  }) {
    final _svg.BytesLoader loader;
    if (_isVecFormat) {
      loader = _vg.AssetBytesLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
      );
    } else {
      loader = _svg.SvgAssetLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
        theme: theme,
        colorMapper: colorMapper,
      );
    }
    return _svg.SvgPicture(
      loader,
      key: key,
      matchTextDirection: matchTextDirection,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      allowDrawingOutsideViewBox: allowDrawingOutsideViewBox,
      placeholderBuilder: placeholderBuilder,
      semanticsLabel: semanticsLabel,
      excludeFromSemantics: excludeFromSemantics,
      colorFilter:
          colorFilter ??
          (color == null ? null : ColorFilter.mode(color, colorBlendMode)),
      clipBehavior: clipBehavior,
      cacheColorFilter: cacheColorFilter,
    );
  }

  String get path => _assetName;

  String get keyName => _assetName;
}
