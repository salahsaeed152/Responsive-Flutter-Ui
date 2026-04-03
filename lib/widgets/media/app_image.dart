import 'package:cached_network_image/cached_network_image.dart';
import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_fade/image_fade.dart';
import 'package:lottie/lottie.dart';
import 'package:reckit_flutter_task/core/styles/sizes.dart';
import 'package:reckit_flutter_task/core/theme/utils/app_colors.dart';

const kCacheImageWidth = 700;

class AppImage extends StatelessWidget {
  final String imageUrl;
  final double? width;
  final double? height;
  final BoxFit? fit;
  final Color? color;
  final String? package;
  final Widget? errorWidget;
  final Widget? loadingWidget;
  final Alignment alignment;
  final bool useExtendedImage;

  const AppImage({
    required this.imageUrl,
    super.key,
    this.width,
    this.height,
    this.fit,
    this.color,
    this.package,
    this.errorWidget,
    this.loadingWidget,
    this.alignment = Alignment.center,
    this.useExtendedImage = true,
  });

  @override
  Widget build(BuildContext context) {
    const imageProxy = '';
    final isSvgImage = imageUrl.split('.').last == 'svg';
    final isLottieImage = imageUrl.split('.').last == 'json';

    if (imageUrl.isEmpty) {
      return const SizedBox();
    }

    final cacheWidth = width != null && (width ?? 0) > 0
        ? (width! * 2.5).toInt()
        : kCacheImageWidth;

    if (!imageUrl.contains('http')) {
      if (isSvgImage) {
        return SvgPicture.asset(
          imageUrl,
          width: width,
          height: height,
          fit: fit ?? BoxFit.contain,
          colorFilter: color != null
              ? ColorFilter.mode(color!, BlendMode.srcIn)
              : null,
          alignment: alignment,
          package: package,
          errorBuilder: (context, url, error) =>
              const Icon(Icons.no_photography, color: MyAppColors.grey),
        );
      }

      if (isLottieImage) {
        return Lottie.asset(
          imageUrl,
          repeat: true,
          reverse: true,
          animate: true,
          width: width,
          height: height,
          alignment: alignment,
          fit: fit ?? BoxFit.contain,
          errorBuilder: (context, url, error) =>
              const Icon(Icons.no_photography, color: MyAppColors.grey),
        );
      }

      if (useExtendedImage) {
        return ExtendedImage.asset(
          imageUrl,
          width: width,
          height: height,
          fit: fit,
          color: color,
          package: package,
          alignment: alignment,
          cacheWidth: cacheWidth,
        );
      } else {
        return Image.asset(
          imageUrl,
          width: width,
          height: height,
          fit: fit,
          color: color,
          package: package,
          alignment: alignment,
          cacheWidth: cacheWidth,
          errorBuilder: (context, url, error) =>
              const Icon(Icons.no_photography, color: MyAppColors.grey),
        );
      }
    }

    if (isSvgImage) {
      return SvgPicture.network(
        '$imageProxy$imageUrl',
        width: width,
        height: height,
        fit: fit ?? BoxFit.contain,
        colorFilter: color != null
            ? ColorFilter.mode(color!, BlendMode.srcIn)
            : null,
        alignment: alignment,
        errorBuilder: (context, url, error) =>
            const Icon(Icons.no_photography, color: MyAppColors.grey),
      );
    }

    if (isLottieImage) {
      return Lottie.network(
        imageUrl,
        repeat: true,
        reverse: true,
        animate: true,
        width: width,
        height: height,
        alignment: alignment,
        fit: fit ?? BoxFit.contain,
        errorBuilder: (context, url, error) =>
            const Icon(Icons.no_photography, color: MyAppColors.grey),
      );
    }

    if (useExtendedImage) {
      return ExtendedImage.network(
        '$imageProxy$imageUrl',
        width: width,
        height: height,
        fit: fit,
        color: color,
        alignment: alignment,
        cacheWidth: cacheWidth,
        loadStateChanged: (state) {
          switch (state.extendedImageLoadState) {
            case LoadState.completed:
              // return state.completedWidget;
              return ImageFade(
                image: state.imageProvider,
                width: width,
                height: height,
                fit: fit ?? BoxFit.scaleDown,
                alignment: alignment,
                // duration: const Duration(milliseconds: 250),
                // slow fade for newly loaded images:
                duration: const Duration(milliseconds: 100),

                // if the image is loaded synchronously (ex. from memory), fade in faster:
                syncDuration: const Duration(milliseconds: 50),

                // shown behind everything:
                // placeholder: Container(
                //   color: Colors.black.withOpacity(0.5),
                //   alignment: Alignment.center,
                //   child: Icon(
                //     Icons.photo,
                //     color: Colors.white30,
                //     size: Sizes.s80.r,
                //   ),
                // ),

                // // shows progress while loading an image:
                // loadingBuilder: (context, progress, chunkEvent) => Center(
                //   child: CircularProgressIndicator.adaptive(value: progress),
                // ),

                // // displayed when an error occurs:
                // errorBuilder: (context, error) => Container(
                //   color: const Color(0xFF6F6D6A),
                //   alignment: Alignment.center,
                //   child: Icon(
                //     Icons.warning,
                //     color: Colors.black26,
                //     size: Sizes.s70.r,
                //   ),
                // ),
              );
            case LoadState.loading:
              return loadingWidget ??
                  Opacity(
                    opacity: 0.5,
                    child: Container(
                      color: Colors.black.withValues(alpha: 0.3),
                      alignment: Alignment.center,
                      child: Icon(
                        Icons.photo,
                        color: Colors.white30,
                        size: Sizes.s80.r,
                      ),
                    ),
                  );
            case LoadState.failed:
              return errorWidget ??
                  const Icon(Icons.no_photography, color: MyAppColors.grey);
          }
        },
      );
    } else {
      return CachedNetworkImage(
        imageUrl: '$imageProxy$imageUrl',
        width: width,
        height: height,
        fit: fit,
        color: color,
        alignment: alignment,
        // cacheWidth: cacheWidth,
        errorWidget: (context, error, stackTrace) {
          return errorWidget ??
              const Icon(Icons.no_photography, color: MyAppColors.grey);
        },
        placeholder: (context, loadingProgress) {
          return const Center(child: CircularProgressIndicator.adaptive());
        },
      );
    }
  }
}
