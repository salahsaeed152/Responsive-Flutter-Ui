import 'package:flutter/material.dart';
import 'package:reckit_flutter_task/core/styles/sizes.dart';
import 'package:reckit_flutter_task/core/utils/gen/assets.gen.dart';
import 'package:reckit_flutter_task/widgets/media/app_image.dart';

class CustomWebAppBar extends StatefulWidget implements PreferredSizeWidget {
  final String userName;
  final String userImage;
  final String appLogo;
  final List<String> navItems;
  final int selectedIndex;
  final ValueChanged<int>? onNavItemSelected;
  final VoidCallback? onProfileTap;
  final VoidCallback? onNotificationsTap;
  final VoidCallback? onSettingsTap;
  final Color? backgroundColor;
  final Color? primaryColor;

  const CustomWebAppBar({
    super.key,
    required this.userName,
    required this.userImage,
    required this.navItems,
    required this.appLogo,
    this.selectedIndex = 0,
    this.onNavItemSelected,
    this.onProfileTap,
    this.onNotificationsTap,
    this.onSettingsTap,
    this.backgroundColor = Colors.white,
    this.primaryColor,
  });

  @override
  State<CustomWebAppBar> createState() => _CustomWebAppBarState();

  @override
  Size get preferredSize => const Size.fromHeight(64);
}

class _CustomWebAppBarState extends State<CustomWebAppBar>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();

    _tabController = TabController(
      length: widget.navItems.length,
      vsync: this,
      initialIndex: widget.selectedIndex,
    );

    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        widget.onNavItemSelected?.call(_tabController.index);
      }
    });
  }

  @override
  void didUpdateWidget(CustomWebAppBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedIndex != widget.selectedIndex) {
      _tabController.index = widget.selectedIndex;
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final primaryColor = widget.primaryColor ?? Theme.of(context).primaryColor;

    return Container(
      height: widget.preferredSize.height,
      padding: const EdgeInsets.symmetric(horizontal: Sizes.s40),
      decoration: BoxDecoration(
        color: widget.backgroundColor,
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
          // 🟦 Logo
          AppImage(
            imageUrl: widget.appLogo,
            width: Sizes.s80,
            height: Sizes.s40,
          ),

          const Spacer(),

          // 🧭 Tab Bar for navigation
          Expanded(
            flex: 2,
            child: TabBar(
              controller: _tabController,
              isScrollable: true,
              labelColor: primaryColor,
              unselectedLabelColor: const Color(0xFF999999),
              labelStyle: const TextStyle(
                fontSize: Sizes.s14,
                fontWeight: FontWeight.w400,
              ),
              unselectedLabelStyle: const TextStyle(
                fontSize: Sizes.s14,
                fontWeight: FontWeight.w400,
              ),
              indicator: UnderlineTabIndicator(
                borderSide: BorderSide(color: primaryColor, width: 3),
              ),
              dividerColor: Colors.transparent,
              dividerHeight: Sizes.zero,
              indicatorSize: TabBarIndicatorSize.label,
              tabs: widget.navItems.map((title) => Tab(text: title)).toList(),
            ),
          ),

          // 🧍 User Section
          IntrinsicHeight(
            child: Row(
              children: [
                Container(
                  width: 1,
                  margin: const EdgeInsetsDirectional.only(
                    start: Sizes.s12,
                    end: Sizes.s16,
                    top: Sizes.s6,
                    bottom: Sizes.s6,
                  ),
                  color: const Color(0xff484848),
                ),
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
                  width: 1,
                  margin: const EdgeInsetsDirectional.only(
                    start: Sizes.s12,
                    end: Sizes.s16,
                    top: Sizes.s6,
                    bottom: Sizes.s6,
                  ),
                  color: const Color(0xff484848),
                ),
                GestureDetector(
                  onTap: widget.onProfileTap,
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: Sizes.s18,
                        backgroundImage: AssetImage(widget.userImage),
                        backgroundColor: primaryColor.withValues(alpha: 0.1),
                      ),
                      const SizedBox(width: Sizes.s12),
                      Text(
                        widget.userName,
                        style: const TextStyle(
                          fontSize: Sizes.s14,
                          color: Colors.white,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(width: Sizes.s4),
                      const Icon(
                        Icons.keyboard_arrow_down_outlined,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
