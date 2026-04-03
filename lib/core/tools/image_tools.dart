import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';
import 'package:reckit_flutter_task/core/config/enums.dart';
import 'package:reckit_flutter_task/core/helper/image_utils.dart';
import 'package:reckit_flutter_task/widgets/state_renderer/loading_widget.dart';

class ImageTools {
  ImageTools._();

  static final ImagePicker _picker = ImagePicker();

  static Future<List<File>?> pickMultipleImages() async {
    try {
      final images = await _picker.pickMultiImage();
      return images.map((e) => ImageUtils.convertXFileToFile(e)).toList();
    } catch (e) {
      return null;
    }
  }

  static Future<List<File>?> pickMultipleMedia() async {
    try {
      final images = await _picker.pickMultipleMedia();
      return images.map((e) => ImageUtils.convertXFileToFile(e)).toList();
    } catch (e) {
      return null;
    }
  }

  static Future<File?> pickPhotoFromCamera() async {
    try {
      final image = await _picker.pickImage(source: ImageSource.camera);
      return ImageUtils.convertXFileToFile(image);
    } catch (e) {
      return null;
    }
  }

  static Future<dynamic> getSizeOfImages(List<String> urlImages) async {
    final transformedImages = [];
    for (int i = 0; i < urlImages.length; i++) {
      final imageObject = {};
      await rootBundle
          .load(urlImages[i])
          .then(
            (value) => {
              imageObject['path'] = urlImages[i],
              imageObject['size'] = value.lengthInBytes,
            },
          );
      transformedImages.add(imageObject);
    }
    return transformedImages;
  }

  static ImageType getImageTypeFromPath(String path) {
    if (path.startsWith('assets/')) {
      return ImageType.assets;
    } else if (path.startsWith('http://') || path.startsWith('https://')) {
      return ImageType.network;
    } else if (File(path).existsSync()) {
      return ImageType.file;
    } else {
      return ImageType.assets;
    }
  }

  static ImageProvider<Object> getImageProviderByType(String image) {
    final ImageType type = ImageTools.getImageTypeFromPath(image);
    switch (type) {
      case ImageType.assets:
        return ExtendedAssetImageProvider(image);
      case ImageType.network:
        return CachedNetworkImageProvider(image);
      case ImageType.file:
        return ExtendedFileImageProvider(File(image));

      default:
        return ExtendedAssetImageProvider(image);
    }
  }

  static Widget getImageWidgetByType(BuildContext context, String image) {
    final type = ImageTools.getImageTypeFromPath(image);
    switch (type) {
      case ImageType.assets:
        return ExtendedImage.asset(
          image,
          fit: BoxFit.cover,
          width: MediaQuery.sizeOf(context).width,
        );
      case ImageType.network:
        return CachedNetworkImage(
          placeholder: (context, url) => const LoadingWidget(),
          imageBuilder: (context, imageProvider) {
            return Container(
              decoration: BoxDecoration(
                image: DecorationImage(image: imageProvider, fit: BoxFit.cover),
              ),
            );
          },
          width: MediaQuery.sizeOf(context).width,
          imageUrl: image,
          fit: BoxFit.cover,
        );

      case ImageType.file:
        return ExtendedImage.file(
          File(image),
          fit: BoxFit.cover,
          width: MediaQuery.sizeOf(context).width,
        );

      default:
        return ExtendedImage.asset(
          image,
          fit: BoxFit.cover,
          width: MediaQuery.sizeOf(context).width,
        );
    }
  }

  static File compressAndResizeImage(File file) {
    final img.Image? image = img.decodePng(file.readAsBytesSync());

    // Resize the image to have the longer side be 800 pixels
    int width;
    int height;

    if (image!.width > image.height) {
      width = 800;
      height = (image.height / image.width * 800).round();
    } else {
      height = 800;
      width = (image.width / image.height * 800).round();
    }

    final img.Image resizedImage = img.copyResize(
      image,
      width: width,
      height: height,
    );

    // Compress the image with JPEG format
    final List<int> compressedBytes = img.encodeJpg(
      resizedImage,
      quality: 85,
    ); // Adjust quality as needed

    // Save the compressed image to a file
    final File compressedFile = File(
      file.path.replaceFirst('.jpg', '_compressed.jpg'),
    );
    compressedFile.writeAsBytesSync(compressedBytes);

    return compressedFile;
  }

  static Uint8List encodeImage(img.Image image) {
    return img.encodePng(image);
  }
}

extension ImageExtension on num {
  int cacheSize(BuildContext context) {
    return (this * MediaQuery.of(context).devicePixelRatio).round();
  }
}
