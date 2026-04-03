import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:reckit_flutter_task/core/config/enums.dart';
import 'package:reckit_flutter_task/core/extensions/ctx_extension.dart';
import 'package:reckit_flutter_task/core/theme/utils/typography.dart';

class ImageUtils {
  ImageUtils._();

  static Future<File> imageToFile({
    required String imageName,
    required String ext,
  }) async {
    final bytes = await rootBundle.load('assets/$imageName.$ext');

    final String tempPath = (await getTemporaryDirectory()).path;

    final File file = File('$tempPath/profile.png');

    await file.writeAsBytes(
      bytes.buffer.asUint8List(bytes.offsetInBytes, bytes.lengthInBytes),
    );
    return file;
  }

  static Future<File> fileFromImageUrl(String imageUrl) async {
    try {
      /// Get Image from server
      final Response res = await Dio().get<List<int>>(
        imageUrl,
        options: Options(responseType: ResponseType.bytes),
      );

      /// Get App local storage
      final Directory appDir = await getApplicationDocumentsDirectory();

      /// Generate Image Name
      final String imageName = imageUrl.split('/').last;

      /// Create Empty File in app dir & fill with new image
      final File file = File(join(appDir.path, imageName));

      file.writeAsBytesSync(res.data as List<int>);

      return file;
    } catch (e) {
      throw Exception('Error To Convert it to file');
    }
  }

  static Future<MultipartFile> uploadImageToAPI(XFile image) async {
    return MultipartFile.fromFile(
      image.path,
      filename: image.path.split('/').last,
    );
  }

  static File convertXFileToFile(XFile? xFile) {
    if (xFile == null) {
      throw ArgumentError('XFile cannot be null');
    }
    return File(xFile.path);
  }

  static Future imageTypePick(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      builder: (context) {
        final tr = context.tr;
        return SizedBox(
          height: 120.h,
          child: Material(
            color: Colors.white,
            child: Column(
              children: [
                ListTile(
                  onTap: () => Navigator.pop(context, 0),
                  leading: const Icon(Icons.camera),
                  title: Text(
                    tr.takeAPhoto,
                    style: AppTextStyle.bodyLarge.copyWith(
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  tileColor: Colors.white,
                ),
                ListTile(
                  onTap: () => Navigator.pop(context, 1),
                  leading: const Icon(Icons.image_outlined),
                  title: Text(
                    tr.pickFromGallery,
                    style: AppTextStyle.bodyLarge.copyWith(
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  tileColor: Colors.white,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static Uint8List convertImageFileToUint8List(String imagePath) {
    final File imageFile = File(imagePath);
    final List<int> imageBytes = imageFile.readAsBytesSync();
    return Uint8List.fromList(imageBytes);
  }

  static ImageFormat detectImageFormat(String imagePath) {
    final fileExtension = extension(imagePath);
    switch (fileExtension) {
      case '.svg':
        return ImageFormat.svg;
      case '.png':
      case '.jpeg':
      case '.jpg':
        return ImageFormat.image;
      default:
        return ImageFormat.image;
    }
  }

  static bool isNetworkImage(String imagePath) {
    return imagePath.startsWith('http://') || imagePath.startsWith('https://');
  }
}
