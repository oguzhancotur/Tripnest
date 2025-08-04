import 'package:flutter/material.dart';
import 'package:tripnest/core/theme/app_colors.dart';

class AppTextStyles {
  static TextStyle headline1 = const TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    fontFamily: 'Montserrat',
  );

  static TextStyle headline2 = const TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    fontFamily: 'Montserrat',
  );

  static TextStyle bodyText1 = const TextStyle(
    fontSize: 16,
    fontFamily: 'Montserrat',
  );

  static TextStyle bodyText2 = const TextStyle(
    fontSize: 14,
    fontFamily: 'Montserrat',
  );

  static TextStyle buttonTextStyle = const TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    fontFamily: 'Montserrat',
  );

  static void initializeTextStyles(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    headline1 = headline1.copyWith(color: textTheme.headlineLarge?.color);
    headline2 = headline2.copyWith(color: textTheme.headlineMedium?.color);
    bodyText1 = bodyText1.copyWith(color: textTheme.bodyLarge?.color);
    bodyText2 = bodyText2.copyWith(color: textTheme.bodyMedium?.color);
    buttonTextStyle = buttonTextStyle.copyWith(color: textTheme.labelLarge?.color);
  }
}
