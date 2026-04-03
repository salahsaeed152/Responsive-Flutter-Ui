import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:reckit_flutter_task/core/styles/sizes.dart';

import '../../core/theme/utils/typography.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton._({
    required this.label,
    this.textColor = Colors.white,
    this.backgroundColor,
    this.width,
    this.height,
    this.isLoading,
    this.onPressed,
    this.isEnabled = true,
  });
  final String label;
  final void Function()? onPressed;
  final Color textColor;
  final Color? backgroundColor;
  final double? width;
  final double? height;
  final bool? isLoading;
  final bool isEnabled;

  factory PrimaryButton({
    required String label,
    void Function()? onPressed,
    Color textColor = Colors.white,
    Color? backgroundColor,
    double? width,
    double? height,
    bool isEnabled = true,
  }) {
    return PrimaryButton._(
      label: label,
      backgroundColor: backgroundColor,
      height: height,
      onPressed: onPressed,
      textColor: textColor,
      width: width,
      isEnabled: isEnabled,
    );
  }

  factory PrimaryButton.future({
    required String label,
    void Function()? onPressed,
    Color textColor = Colors.white,
    Color? backgroundColor,
    double? width,
    double? height,
    required bool isLoading,
    bool isEnabled = true,
  }) {
    return PrimaryButton._(
      label: label,
      backgroundColor: backgroundColor,
      height: height,
      onPressed: onPressed,
      textColor: textColor,
      width: width,
      isLoading: isLoading,
      isEnabled: isEnabled,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? 272.w,
      height: height ?? Sizes.s36.h,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor:
              backgroundColor ?? Theme.of(context).colorScheme.primary,
          foregroundColor: textColor,
        ),
        onPressed: (isEnabled && onPressed != null) ? onPressed : null,
        child: (isLoading != null && isLoading!)
            ? Semantics(
                label: 'Loading button',
                child: CircularProgressIndicator.adaptive(
                  valueColor: AlwaysStoppedAnimation(textColor),
                  backgroundColor: textColor,
                  strokeWidth: 2.0,
                ),
              )
            : Text(
                label,
                style: AppTextStyle.button.copyWith(color: textColor),
              ),
      ),
    );
  }
}
