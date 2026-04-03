import 'package:flutter/material.dart';
import 'package:reckit_flutter_task/core/extensions/ctx_extension.dart';
import 'package:reckit_flutter_task/core/styles/sizes.dart';
import 'package:reckit_flutter_task/core/theme/utils/app_colors.dart';
import 'package:reckit_flutter_task/core/theme/utils/typography.dart';

class EmptyStateWidget extends StatelessWidget {
  const EmptyStateWidget({super.key, this.message, this.textColor});
  final String? message;
  final Color? textColor;
  @override
  Widget build(BuildContext context) {
    final tr = context.tr;
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Center(
        child: Text(
          message ?? tr.noItemsFound,
          style: TextStyle(fontSize: FontSizes.f16, color: textColor),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

class EmptyState extends StatelessWidget {
  final Widget icon;
  final String title;
  final String description;

  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(Sizes.horizontal),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Sizes.s20),
        border: Border.all(color: const Color(0xffEBEBEB)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          icon,
          const SizedBox(height: Sizes.s8),
          Text(
            title,
            style: AppTextStyle.titleMedium.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            description,
            style: AppTextStyle.bodyLarge.copyWith(
              fontSize: Sizes.font14,
              fontWeight: FontWeight.w400,
              color: MyAppColors.lightGrayTextColor,
            ),
          ),
        ],
      ),
    );
  }
}
