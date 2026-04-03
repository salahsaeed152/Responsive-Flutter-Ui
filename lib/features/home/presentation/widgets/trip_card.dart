import 'dart:ui';

import 'package:avatar_stack/avatar_stack.dart';
import 'package:avatar_stack/positions.dart';
import 'package:flutter/material.dart';
import 'package:reckit_flutter_task/core/extensions/ctx_extension.dart';
import 'package:reckit_flutter_task/core/helper/date_helper.dart';
import 'package:reckit_flutter_task/core/styles/sizes.dart';
import 'package:reckit_flutter_task/core/theme/utils/app_colors.dart';
import 'package:reckit_flutter_task/core/theme/utils/typography.dart';
import 'package:reckit_flutter_task/core/utils/gen/assets.gen.dart';
import 'package:reckit_flutter_task/features/home/domain/entities/trip_entity.dart';
import 'package:reckit_flutter_task/widgets/media/app_image.dart';

class TripCard extends StatelessWidget {
  final TripEntity trip;
  final bool isMobile;
  final VoidCallback? onTap;
  final double? width;

  const TripCard({
    super.key,
    required this.trip,
    required this.isMobile,
    this.onTap,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return GestureDetector(
          onTap: onTap,
          child: Container(
            height: 322,
            width: width ?? 243,
            decoration: BoxDecoration(
              color: MyAppColors.cardBackground,
              borderRadius: BorderRadius.circular(Sizes.s16),
            ),
            child: Stack(
              alignment: AlignmentDirectional.topCenter,
              children: [
                // Trip Image
                ClipRRect(
                  borderRadius: const BorderRadiusDirectional.vertical(
                    top: Radius.circular(Sizes.s16),
                    // bottom: Radius.circular(Sizes.s16),
                  ),
                  child: AppImage(
                    imageUrl: trip.coverImage,
                    width: context.width,
                    height: constraints.maxHeight * 0.75,
                    fit: BoxFit.cover,
                    // useExtendedImage: false,
                  ),
                ),

                // Trip Info
                PositionedDirectional(
                  bottom: 0,
                  start: 0,
                  end: 0,
                  child: GlassTripCard(trip: trip),
                ),

                // More Button
                PositionedDirectional(
                  top: Sizes.s8,
                  end: Sizes.s8,
                  child: CircleAvatar(
                    backgroundColor: Colors.black.withValues(alpha: 0.7),
                    minRadius: Sizes.s20,
                    maxRadius: Sizes.s20,
                    child: AppImage(imageUrl: Assets.svg.moreHorizontal.path),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class GlassTripCard extends StatelessWidget {
  final TripEntity trip;

  const GlassTripCard({super.key, required this.trip});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Sizes.s16),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            MyAppColors.cardBackground.withValues(alpha: 0.8),
            MyAppColors.cardBackground.withValues(alpha: 0.5),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(
          bottom: Radius.circular(Sizes.s16),
        ),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: Sizes.s16,
              vertical: Sizes.s8,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Status
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: Sizes.s8,
                    vertical: Sizes.s2,
                  ),
                  decoration: BoxDecoration(
                    color: trip.status.color.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(Sizes.s100),
                    border: Border.all(
                      color: trip.status.color.withValues(alpha: 0.25),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        trip.status.label,
                        style: AppTextStyle.subHeadline.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(width: Sizes.s6),
                      const Icon(
                        Icons.keyboard_arrow_down,
                        color: Colors.white,
                        size: Sizes.s16,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: Sizes.s12),

                // Item Title
                Text(
                  trip.title,
                  style: AppTextStyle.titleLarge.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w400,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: Sizes.s6),

                // Date Range
                Row(
                  children: [
                    AppImage(
                      imageUrl: Assets.svg.calendar.path,
                      width: Sizes.s16,
                      height: Sizes.s16,
                    ),
                    const SizedBox(width: Sizes.s6),
                    Flexible(
                      child: FittedBox(
                        child: Text(
                          DateHelper.getFormattedDuration(
                            trip.dates.start,
                            trip.dates.end,
                          ),
                          style: AppTextStyle.caption.copyWith(
                            color: MyAppColors.dividerColor,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                // Divider
                const SizedBox(height: Sizes.s8),
                Divider(
                  color: MyAppColors.dividerColor.withValues(alpha: 0.3),
                  thickness: 1,
                  height: Sizes.s20,
                ),
                const SizedBox(height: Sizes.s8),

                // Unfinished Tasks
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: Sizes.s30,
                        child: WidgetStack(
                          positions: RestrictedAmountPositions(
                            maxAmountItems: 3,
                            maxCoverage: 0.5,
                            minCoverage: 0.5,
                          ),
                          stackedWidgets: List.generate(
                            trip.participants.length,
                            (index) => Container(
                              decoration: const BoxDecoration(
                                color: MyAppColors.lightCardBackground,
                                shape: BoxShape.circle,
                              ),
                              child: AppImage(
                                imageUrl: trip.participants[index].avatarUrl,
                                loadingWidget: const CircleAvatar(
                                  backgroundColor:
                                      MyAppColors.lightCardBackground,
                                  minRadius: Sizes.s24,
                                  maxRadius: Sizes.s24,
                                  child: SizedBox(
                                    width: Sizes.s24,
                                    height: Sizes.s24,
                                    child: Center(
                                      child: Icon(
                                        Icons.no_photography,
                                        color: MyAppColors.grey,
                                        size: Sizes.s14,
                                      ),
                                    ),
                                  ),
                                ),
                                errorWidget: const CircleAvatar(
                                  backgroundColor:
                                      MyAppColors.lightCardBackground,
                                  minRadius: Sizes.s24,
                                  maxRadius: Sizes.s24,
                                  child: SizedBox(
                                    width: Sizes.s24,
                                    height: Sizes.s24,
                                    child: Center(
                                      child: Icon(
                                        Icons.no_photography,
                                        color: MyAppColors.grey,
                                        size: Sizes.s14,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          buildInfoWidget: (surplus, context) {
                            return CircleAvatar(
                              backgroundColor: MyAppColors.lightCardBackground,
                              minRadius: Sizes.s32,
                              maxRadius: Sizes.s32,
                              child: Text(
                                '+$surplus',
                                style: AppTextStyle.labelMedium.copyWith(
                                  color: MyAppColors.primary,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '${trip.unfinishedTasks} unfinished task${trip.unfinishedTasks != 1 ? 's' : ''}',
                      style: AppTextStyle.caption.copyWith(
                        color: MyAppColors.dividerColor,
                        fontWeight: FontWeight.w400,
                      ),
                      maxLines: 1,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
