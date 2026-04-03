import 'package:flutter/material.dart';
import 'package:reckit_flutter_task/core/utils/gen/assets.gen.dart';
import 'package:reckit_flutter_task/widgets/media/app_image.dart';

class AppNameLogo extends StatelessWidget {
  const AppNameLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return AppImage(imageUrl: Assets.png.appLogo.path);
  }
}
