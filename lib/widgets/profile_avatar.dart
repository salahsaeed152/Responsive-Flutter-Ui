import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:reckit_flutter_task/core/extensions/ctx_extension.dart';
import 'package:reckit_flutter_task/core/helper/image_utils.dart';
import 'package:reckit_flutter_task/widgets/media/pick_image.dart';

import '../core/theme/utils/app_colors.dart';
import '../core/theme/utils/typography.dart';

class ProfileAvatar extends StatefulWidget {
  const ProfileAvatar({
    super.key,
    this.imageUrl,
    this.radius = 60,
    this.onChangeProfile,
  });

  final String? imageUrl;
  final double radius;
  final void Function(File image)? onChangeProfile;

  @override
  State<ProfileAvatar> createState() => _ProfileAvatarState();
}

class _ProfileAvatarState extends State<ProfileAvatar> {
  File? image;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr;
    return GestureDetector(
      onTap: () async {
        await updateProfileImage();
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            backgroundColor: MyAppColors.greyLight,
            radius: widget.radius.r,
            child: CircleAvatar(
              backgroundColor: MyAppColors.greyLight,
              radius: widget.radius.r - 1,
              backgroundImage: getImage(),
              child: PlaceholderWidget(
                image: image,
                imageUrl: widget.imageUrl,
                radius: widget.radius,
              ),
            ),
          ),
          TextButton(
            onPressed: () async {
              await updateProfileImage();
            },
            child: Text(
              widget.imageUrl == null ? tr.upload_picture : tr.change_picture,
              style: AppTextStyle.button.copyWith(
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ],
      ),
    );
  }

  ImageProvider? getImage() {
    if (image != null) {
      return FileImage(image!);
    } else if (widget.imageUrl != null &&
        ImageUtils.isNetworkImage(widget.imageUrl ?? '')) {
      return CachedNetworkImageProvider(widget.imageUrl!);
    } else {
      return null;
    }
  }

  Future<void> updateProfileImage() async {
    final xFile = await showImagePickerSheet(context);
    if (xFile != null) {
      image = ImageUtils.convertXFileToFile(xFile);
      widget.onChangeProfile?.call(image!);
      setState(() {});
    }
  }
}

class PlaceholderWidget extends StatelessWidget {
  const PlaceholderWidget({
    super.key,
    required this.image,
    required this.imageUrl,
    required this.radius,
  });

  final File? image;
  final String? imageUrl;
  final double radius;

  @override
  Widget build(BuildContext context) {
    if (image != null || imageUrl != null) {
      return const SizedBox.shrink();
    } else {
      return Icon(Icons.edit, color: MyAppColors.diamond, size: radius.r / 2);
    }
  }
}
