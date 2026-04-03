import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:reckit_flutter_task/core/extensions/ctx_extension.dart';
import 'package:reckit_flutter_task/core/styles/sizes.dart';
import 'package:reckit_flutter_task/widgets/buttons/primary_button.dart';

Future<XFile?> showImagePickerSheet(BuildContext context) async {
  return showModalBottomSheet<XFile>(
    context: context,
    constraints: BoxConstraints(minWidth: MediaQuery.sizeOf(context).width),
    builder: (context) {
      return const ImagePickSheet();
    },
  );
}

Future<XFile?> openMedia() async {
  final media = await ImagePicker().pickMedia();
  return media;
}

Future<List<XFile?>> chooseMultipleImage() async {
  final media = await ImagePicker().pickMultiImage();
  return media;
}

Future<List<XFile?>> chooseMultipleVideos() async {
  final media = await ImagePicker().pickMultipleMedia();
  return media;
}

Future<XFile?> openCamera() async {
  final media = await ImagePicker().pickImage(source: ImageSource.camera);
  return media;
}

Future<XFile?> openVideo() async {
  final media = await ImagePicker().pickVideo(source: ImageSource.camera);
  return media;
}

class ImagePickSheet extends StatelessWidget {
  const ImagePickSheet({super.key});

  static final ImagePicker _picker = ImagePicker();

  @override
  Widget build(BuildContext context) {
    final tr = context.tr;
    return Padding(
      padding: const EdgeInsets.all(
        Sizes.horizontal,
      ).copyWith(bottom: MediaQuery.paddingOf(context).bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PrimaryButton(
            label: tr.open_media_library,
            onPressed: () async {
              // Pick singe image
              final XFile? media = await _picker.pickImage(
                source: ImageSource.gallery,
              );

              if (context.mounted) {
                Navigator.of(context).pop(media);
              }
            },
          ),
          const SizedBox(height: Sizes.s10),
          PrimaryButton(
            label: tr.open_camera,
            onPressed: () async {
              final XFile? photo = await _picker.pickImage(
                source: ImageSource.camera,
              );

              if (context.mounted) {
                Navigator.of(context).pop(photo);
              }
            },
          ),
        ],
      ),
    );
  }
}
