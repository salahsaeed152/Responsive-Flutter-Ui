import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:reckit_flutter_task/core/extensions/ctx_extension.dart';
import 'package:reckit_flutter_task/core/styles/sizes.dart';
import 'package:reckit_flutter_task/core/theme/utils/app_colors.dart';
import 'package:reckit_flutter_task/core/theme/utils/typography.dart';
import 'package:reckit_flutter_task/widgets/buttons/primary_button.dart';

class ErrorStateWidget extends StatelessWidget {
  const ErrorStateWidget({
    super.key,
    required this.message,
    this.onTap,
    this.statusCode,
  });
  final String message;
  final int? statusCode;
  final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    final tr = context.tr;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.error, size: Sizes.s50.r, color: MyAppColors.red),
        const SizedBox(height: Sizes.s20),
        Text(
          message,
          style: AppTextStyle.titleMedium.copyWith(fontWeight: FontWeight.w400),
        ),
        SizedBox(height: Sizes.s20.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: Sizes.s30.w),
          child: PrimaryButton(
            label: tr.tryAgain,
            onPressed: () => onTap?.call(),
          ),
        ),
      ],
    );
  }
}
