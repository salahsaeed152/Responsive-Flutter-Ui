import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:reckit_flutter_task/core/styles/sizes.dart';
import 'package:reckit_flutter_task/core/utils/gen/assets.gen.dart';
import 'package:reckit_flutter_task/widgets/media/app_image.dart';

class CustomMobileAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final String userImage;
  final String appLogo;
  final VoidCallback? onProfileTap;
  final VoidCallback? onNotificationsTap;
  final VoidCallback? onSettingsTap;
  final Color? backgroundColor;
  final Color? primaryColor;

  const CustomMobileAppBar({
    super.key,
    required this.userImage,
    required this.appLogo,
    this.onProfileTap,
    this.onNotificationsTap,
    this.onSettingsTap,
    this.backgroundColor = Colors.white,
    this.primaryColor,
  });

  @override
  Widget build(BuildContext context) {
    final themePrimaryColor = primaryColor ?? Theme.of(context).primaryColor;

    return Container(
      height: preferredSize.height,
      padding: const EdgeInsets.symmetric(horizontal: Sizes.s16),
      decoration: BoxDecoration(
        color: backgroundColor,
        border: BoxBorder.fromLTRB(
          bottom: BorderSide(
            color: const Color(0xFF999999).withValues(alpha: 0.3),
          ),
        ),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          AppImage(
            imageUrl: Assets.svg.menu.path,
            width: Sizes.s24,
            height: Sizes.s24,
          ),
          // const Icon(Icons.menu_outlined, color: Colors.white, size: Sizes.s40),
          const SizedBox(width: Sizes.s16),
          // Logo/App Name
          AppImage(imageUrl: appLogo, width: Sizes.s80, height: Sizes.s40),
          const Spacer(),

          // User Profile Section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Sizes.s24),
            child: IntrinsicHeight(
              child: Row(
                children: [
                  AppImage(
                    imageUrl: Assets.svg.settings.path,
                    width: Sizes.s24,
                    height: Sizes.s24,
                  ),
                  const SizedBox(width: Sizes.s12),
                  AppImage(
                    imageUrl: Assets.svg.notification.path,
                    width: Sizes.s24,
                    height: Sizes.s24,
                  ),
                  const SizedBox(width: Sizes.s12),
                  Container(
                    width: Sizes.s1,
                    margin: const EdgeInsetsDirectional.only(
                      end: Sizes.s16,
                      top: Sizes.s6,
                      bottom: Sizes.s6,
                    ),
                    color: const Color(0xff484848),
                  ),
                  GestureDetector(
                    onTap: onProfileTap,
                    child: Row(
                      children: [
                        // User Avatar
                        Container(
                          width: Sizes.s36,
                          height: Sizes.s36,
                          decoration: BoxDecoration(
                            color: themePrimaryColor.withValues(alpha: 0.1),
                            shape: BoxShape.circle,
                          ),
                          child: AppImage(imageUrl: userImage),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(64);
}
