import 'package:flutter/material.dart';

// CustomColors customColors(BuildContext context) =>
//     Theme.of(context).extension<CustomColors>()!;

@immutable
class CustomColors extends ThemeExtension<CustomColors> {
  const CustomColors({
    required this.font28Color,
    required this.font20Color,
    required this.font18Color,
    required this.font16Color,
    required this.font14Color,
    required this.font12Color,
    required this.whiteColor,
    required this.blackColor,
    required this.redColor,
    required this.greenColor,
    required this.greyColor,
    required this.marinerColor,
    required this.loadingIndicatorColor,
    required this.silver,
    required this.grey,
    required this.greyLight,
    required this.diamond,
    required this.gold,
    required this.platinum,
    required this.titanium,
    required this.background,
  });

  final Color font28Color;
  final Color font20Color;
  final Color font18Color;
  final Color font16Color;
  final Color font14Color;
  final Color font12Color;
  final Color whiteColor;
  final Color blackColor;
  final Color redColor;
  final Color greenColor;
  final Color greyColor;
  final Color marinerColor;
  final Color loadingIndicatorColor;
  final Color silver;
  final Color grey;
  final Color greyLight;
  final Color diamond;
  final Color gold;
  final Color platinum;
  final Color titanium;
  final Color background;

  @override
  CustomColors copyWith({
    Color? font28Color,
    Color? font20Color,
    Color? font18Color,
    Color? font16Color,
    Color? font14Color,
    Color? font12Color,
    Color? whiteColor,
    Color? blackColor,
    Color? redColor,
    Color? greenColor,
    Color? greyColor,
    Color? marinerColor,
    Color? loadingIndicatorColor,
    Color? silver,
    Color? grey,
    Color? greyLight,
    Color? diamond,
    Color? gold,
    Color? platinum,
    Color? titanium,
    Color? background,
  }) {
    return CustomColors(
      font28Color: font28Color ?? this.font28Color,
      font20Color: font20Color ?? this.font20Color,
      font18Color: font18Color ?? this.font18Color,
      font16Color: font16Color ?? this.font16Color,
      font14Color: font14Color ?? this.font14Color,
      font12Color: font12Color ?? this.font12Color,
      whiteColor: whiteColor ?? this.whiteColor,
      blackColor: blackColor ?? this.blackColor,
      redColor: redColor ?? this.redColor,
      greenColor: greenColor ?? this.greenColor,
      greyColor: greyColor ?? this.greyColor,
      marinerColor: marinerColor ?? this.marinerColor,
      loadingIndicatorColor:
          loadingIndicatorColor ?? this.loadingIndicatorColor,
      silver: silver ?? this.silver,
      grey: grey ?? this.grey,
      greyLight: greyLight ?? this.greyLight,
      diamond: diamond ?? this.diamond,
      gold: gold ?? this.gold,
      platinum: platinum ?? this.platinum,
      titanium: titanium ?? this.titanium,
      background: background ?? this.background,
    );
  }

  // Controls how the properties change on theme changes
  @override
  CustomColors lerp(ThemeExtension<CustomColors>? other, double t) {
    if (other is! CustomColors) {
      return this;
    }
    return CustomColors(
      font28Color: Color.lerp(font28Color, other.font28Color, t) ?? font28Color,
      font20Color: Color.lerp(font20Color, other.font20Color, t) ?? font20Color,
      font18Color: Color.lerp(font18Color, other.font18Color, t) ?? font18Color,
      font16Color: Color.lerp(font16Color, other.font16Color, t) ?? font16Color,
      font14Color: Color.lerp(font14Color, other.font14Color, t) ?? font14Color,
      font12Color: Color.lerp(font12Color, other.font12Color, t) ?? font12Color,
      whiteColor: Color.lerp(whiteColor, other.whiteColor, t) ?? whiteColor,
      blackColor: Color.lerp(blackColor, other.blackColor, t) ?? blackColor,
      redColor: Color.lerp(redColor, other.redColor, t) ?? redColor,
      greenColor: Color.lerp(greenColor, other.greenColor, t) ?? greenColor,
      greyColor: Color.lerp(greyColor, other.greyColor, t) ?? greyColor,
      marinerColor:
          Color.lerp(marinerColor, other.marinerColor, t) ?? marinerColor,
      loadingIndicatorColor:
          Color.lerp(loadingIndicatorColor, other.loadingIndicatorColor, t) ??
          loadingIndicatorColor,
      silver: Color.lerp(silver, other.silver, t) ?? silver,
      grey: Color.lerp(grey, other.grey, t) ?? grey,
      greyLight: Color.lerp(greyLight, other.greyLight, t) ?? greyLight,
      diamond: Color.lerp(diamond, other.diamond, t) ?? diamond,
      gold: Color.lerp(gold, other.gold, t) ?? gold,
      platinum: Color.lerp(platinum, other.platinum, t) ?? platinum,
      titanium: Color.lerp(titanium, other.titanium, t) ?? titanium,
      background: Color.lerp(background, other.background, t) ?? background,
    );
  }

  // // Controls how it displays when the instance is being passed
  // // to the `print()` method.
  @override
  String toString() =>
      'CustomColors('
      'font28Color: $font28Color, font20Color: $font20Color'
      'font18Color: $font18Color, font16Color: $font16Color, font14Color: $font14Color'
      'font12Color: $font12Color'
      'whiteColor: $whiteColor, blackColor: $blackColor, redColor: $redColor'
      'greenColor: $greenColor, greyColor: $greyColor, marinerColor: $marinerColor'
      'loadingIndicatorColor: $loadingIndicatorColor'
      'silver: $silver, grey: $grey, greyLight: $greyLight'
      'diamond: $diamond, gold: $gold, platinum: $platinum, titanium: $titanium'
      'background: $background'
      ')';
}
