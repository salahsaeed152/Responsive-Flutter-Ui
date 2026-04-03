import 'package:flutter/material.dart';
import 'package:reckit_flutter_task/core/extensions/ctx_extension.dart';

class ImageResize extends StatelessWidget {
  final String url;

  final double? width;
  final double? height;
  final BoxFit? fit;
  final String? tag;
  final double offset;
  final bool isResize;
  final bool hidePlaceHolder;
  final bool forceWhiteBackground;
  final String kImageProxy;
  final Alignment? alignmentImage;

  const ImageResize({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.fit,
    this.tag,
    this.isResize = false,
    this.hidePlaceHolder = false,
    this.offset = 0.0,
    this.forceWhiteBackground = false,
    this.kImageProxy = '',
    this.alignmentImage,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      url,
      width: width ?? context.width,
      height: height ?? context.height,
      fit: fit ?? BoxFit.cover,
      cacheHeight: context.height.toInt(),
      cacheWidth: context.width.toInt(),
      errorBuilder: (context, error, stackTrace) =>
          const Icon(Icons.no_photography),
    );
  }
}
