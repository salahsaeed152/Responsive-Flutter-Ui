import 'package:flutter/material.dart';
import 'package:flutter_platform_widgets/flutter_platform_widgets.dart';
import 'package:reckit_flutter_task/core/styles/sizes.dart';
import 'package:reckit_flutter_task/core/theme/utils/app_colors.dart';

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({
    required this.onPressed,
    required this.child,
    this.onLongPress,
    this.padding = const EdgeInsets.symmetric(
      vertical: Sizes.buttonPaddingV14,
      horizontal: Sizes.buttonPaddingH80,
    ),
    this.constraints,
    this.borderRadius,
    this.buttonColor,
    this.splashColor,
    this.shadowColor,
    this.enableGradient = false,
    this.gradient = MyAppColors.primaryIngredientColor,
    this.elevation = 0,
    super.key,
  });

  final VoidCallback? onPressed;
  final VoidCallback? onLongPress;
  final Widget child;
  final EdgeInsetsGeometry padding;
  final BoxConstraints? constraints;
  final BorderRadius? borderRadius;
  final Color? buttonColor;
  final Color? splashColor;
  final Color? shadowColor;
  final bool enableGradient;
  final Gradient? gradient;
  final double elevation;

  BorderRadius get _borderRadius =>
      borderRadius ?? BorderRadius.circular(Sizes.buttonR24);

  Color? get _buttonColor => enableGradient ? Colors.transparent : buttonColor;

  @override
  Widget build(BuildContext context) {
    return PlatformElevatedButton(
      onPressed: onPressed,
      color: _buttonColor, // Must be provided at top to affect cupertino.
      material: (context, _) {
        return MaterialElevatedButtonData(
          onLongPress: onLongPress,
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            shape: RoundedRectangleBorder(borderRadius: _borderRadius),
            backgroundColor: _buttonColor,
            foregroundColor: splashColor,
            shadowColor: shadowColor,
            elevation: elevation,
          ),
          // Ink is a workaround for gradient until https://github.com/flutter/flutter/issues/89563 is solved.
          child: Ink(
            decoration: BoxDecoration(
              borderRadius: _borderRadius,
              gradient: enableGradient ? gradient : null,
            ),
            child: Container(
              padding: padding,
              constraints: constraints,
              child: child,
            ),
          ),
        );
      },
      cupertino: (context, _) {
        return CupertinoElevatedButtonData(
          padding: EdgeInsets.zero,
          borderRadius: _borderRadius,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: _borderRadius,
              gradient: enableGradient ? gradient : null,
            ),
            padding: padding,
            constraints: constraints,
            child: child,
          ),
        );
      },
    );
  }
}
