import 'package:flutter/material.dart';
import 'package:reckit_flutter_task/core/styles/sizes.dart';
import 'package:reckit_flutter_task/core/theme/utils/app_colors.dart';
import 'package:reckit_flutter_task/core/theme/utils/typography.dart';
import 'package:reckit_flutter_task/core/utils/gen/assets.gen.dart';
import 'package:reckit_flutter_task/features/home/domain/entities/trip_entity.dart';
import 'package:reckit_flutter_task/features/home/presentation/widgets/trip_card.dart';
import 'package:reckit_flutter_task/widgets/buttons/custom_elevated_button.dart';
import 'package:reckit_flutter_task/widgets/media/app_image.dart';
import 'package:responsive_framework/responsive_framework.dart';

class ResponsiveTripsGridView extends StatelessWidget {
  final List<TripEntity> tripsList;

  const ResponsiveTripsGridView({super.key, required this.tripsList});

  @override
  Widget build(BuildContext context) {
    final breakpoint = ResponsiveBreakpoints.of(context);

    debugPrint(
      'breakpoint: ${breakpoint.breakpoint} || screenWidth: ${breakpoint.screenWidth}',
    );

    int crossAxisCount;
    double childAspectRatio;

    // 🔹 Handle all custom breakpoints
    if (breakpoint.equals('SMALL_PHONE')) {
      crossAxisCount = 1;
      childAspectRatio = 0.65;
    } else if (breakpoint.equals('MEDIUM_PHONE')) {
      crossAxisCount = 1;
      childAspectRatio = 0.72;
    } else if (breakpoint.isMobile || breakpoint.isPhone) {
      crossAxisCount = 1;
      childAspectRatio = 1.0;
    } else if (breakpoint.equals('SMALL_TABLET')) {
      crossAxisCount = 2;
      childAspectRatio = 0.82;
    } else if (breakpoint.equals(TABLET)) {
      crossAxisCount = 2;
      childAspectRatio = 0.85;
    } else if (breakpoint.equals('LARGE_TABLET')) {
      crossAxisCount = 3;
      childAspectRatio = 0.85;
    } else if (breakpoint.equals('SMALL_DESKTOP')) {
      crossAxisCount = 4;
      childAspectRatio = 0.66;
    } else if (breakpoint.isDesktop) {
      crossAxisCount = 5;
      childAspectRatio = 0.67;
    } else if (breakpoint.equals('LARGE_DESKTOP')) {
      crossAxisCount = 5;
      childAspectRatio = 0.78;
    } else if (breakpoint.equals('4K')) {
      crossAxisCount = 7;
      childAspectRatio = 0.83;
    } else {
      crossAxisCount = 6;
      childAspectRatio = 0.61;
    }

    final horizontalPadding =
        (breakpoint.equals('SMALL_PHONE') ||
            breakpoint.equals('MEDIUM_PHONE') ||
            breakpoint.isMobile ||
            breakpoint.isPhone)
        ? Sizes.s16
        : Sizes.s40;

    final verticalPadding =
        (breakpoint.equals('SMALL_PHONE') ||
            breakpoint.equals('MEDIUM_PHONE') ||
            breakpoint.isMobile ||
            breakpoint.isPhone)
        ? Sizes.s16
        : Sizes.s24;

    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        // 🔹 Header (Row with "Items" + Actions)
        SliverPersistentHeader(
          pinned: true,
          floating: true,
          delegate: _HeaderDelegate(
            minHeight: 80,
            maxHeight: 100,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding,
                vertical: verticalPadding,
              ).copyWith(top: Sizes.zero),
              child: Container(
                color: MyAppColors.background, // keep background consistent
                alignment: Alignment.center,
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Items',
                        style: AppTextStyle.headlineLarge.copyWith(
                          fontSize: FontSizes.f32,
                          color: Colors.white,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                    IntrinsicHeight(
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: MyAppColors.lightCardBackground,
                            minRadius: Sizes.s24,
                            maxRadius: Sizes.s24,
                            child: AppImage(imageUrl: Assets.svg.filters.path),
                          ),
                          if (!breakpoint.equals('SMALL_PHONE') &&
                              !breakpoint.equals('MEDIUM_PHONE') &&
                              !breakpoint.isMobile &&
                              !breakpoint.isPhone) ...[
                            VerticalDivider(
                              color: const Color(
                                0xFF999999,
                              ).withValues(alpha: 0.3),
                              thickness: 1,
                              width: Sizes.s20,
                            ),
                            CustomElevatedButton(
                              onPressed: () {},
                              buttonColor: MyAppColors.primary,
                              padding: const EdgeInsets.symmetric(
                                horizontal: Sizes.s24,
                                vertical: Sizes.s16,
                              ),
                              constraints: const BoxConstraints(
                                maxWidth: 177,
                                maxHeight: 48,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  AppImage(
                                    imageUrl: Assets.svg.plus.path,
                                    width: Sizes.s20,
                                    height: Sizes.s20,
                                  ),
                                  const SizedBox(width: Sizes.s6),
                                  Text(
                                    'Add a New Item',
                                    style: AppTextStyle.subHeadline.copyWith(
                                      color: Colors.black,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),

        // 🔹 Grid Section
        SliverPadding(
          padding: EdgeInsets.only(
            left: horizontalPadding,
            right: horizontalPadding,
            top: Sizes.s24,
            bottom: MediaQuery.paddingOf(context).bottom + Sizes.s100,
          ),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate((context, index) {
              return TripCard(
                trip: tripsList[index],
                isMobile: breakpoint.isMobile || breakpoint.isPhone,
              );
            }, childCount: tripsList.length),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              childAspectRatio: childAspectRatio,
              crossAxisSpacing: Sizes.s16,
              mainAxisSpacing: Sizes.s20,
            ),
          ),
        ),
      ],
    );
  }
}

class _HeaderDelegate extends SliverPersistentHeaderDelegate {
  final double minHeight;
  final double maxHeight;
  final Widget child;

  _HeaderDelegate({
    required this.minHeight,
    required this.maxHeight,
    required this.child,
  });

  @override
  double get minExtent => minHeight;

  @override
  double get maxExtent => maxHeight;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return child;
  }

  @override
  bool shouldRebuild(_HeaderDelegate oldDelegate) {
    return oldDelegate.minHeight != minHeight ||
        oldDelegate.maxHeight != maxHeight ||
        oldDelegate.child != child;
  }
}
