import 'package:flutter/material.dart';

abstract class MyAppColors {
  static const primary = Color(0xFFFFC268);
  static const secondary = Color(0xFF5B6670);
  static const white = Color(0xFFFFFFFF);
  static const black = Color(0xFF000000);

  static const red = Color(0xFFF93827);
  static const green = Color(0xFF4caf50);
  static const orange = Color(0xFFFABE3C);
  static const silver = Color(0xFFCBC3BB);
  static const grey = Color(0xFF989DA3);
  static const greyLight = Color(0xFFD9D9D9);

  static const diamond = Color(0xFF2D2A26);
  static const gold = Color(0xFFCC9F53);
  static const platinum = Color(0xFF5B6670);
  static const titanium = Color(0xFF752E4A);
  static const background = Color(0xFF000000);
  static const lightGrayTextColor = Color(0xFF777E90);
  static const navGray = Color(0xFF7D7F88);
  static const filterBorderColor = Color(0xFFE6E8EC);
  static const dividerColor = Color(0xFF999999);
  static const wishlistSubtitleTextColor = Color(0xff353945);
  static const gray = Color(0xff7D8588);
  static const cardBackground = Color(0xFF171717);
  static const lightCardBackground = Color(0xFF262626);

  static const LinearGradient primaryIngredientColor = LinearGradient(
    colors: [Color(0xFF244B5A), Color(0xFF2d5768)],
    stops: [0, 1],
  );

  static const colorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: primary,
    onPrimary: white,
    secondary: secondary,
    onSecondary: white,
    error: red,
    onError: white,
    surface: white,
    onSurface: diamond,
  );
}
