import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../core/theme/utils/app_colors.dart';

class CustomNetworkImage extends StatelessWidget {
  const CustomNetworkImage({
    super.key,
    required this.imageUrl,
    this.height,
    this.width,
    this.fit,
    this.alignment = Alignment.center,
  });
  final String imageUrl;
  final double? height;

  final double? width;
  final BoxFit? fit;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: imageUrl,
      height: height,
      width: width,
      fit: fit,
      fadeInCurve: Curves.easeInSine,
      fadeOutCurve: Curves.easeOutSine,
      fadeInDuration: Durations.long1,
      fadeOutDuration: Durations.extralong3,
      alignment: alignment,
      errorWidget: (context, url, error) =>
          const Icon(Icons.no_photography, color: MyAppColors.grey),
      placeholder: (context, url) =>
          const Center(child: CircularProgressIndicator.adaptive()),
    );
  }
}
