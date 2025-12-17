import 'package:flutter/material.dart';
import 'package:trio_clinic/core/theme/app_colors.dart';

final lightTheme = ThemeData(
  fontFamily: "NotoSerif",
  primaryColor: AppColors.primaryLight,
  textTheme: TextTheme(
    headlineLarge: TextStyle(fontWeight: FontWeight.w700, fontSize: 20, color: AppColors.blackColorLight),
    displaySmall:  TextStyle(fontWeight: FontWeight.w400, fontSize: 14, color: AppColors.greyColorLight),
    displayMedium:  TextStyle(fontWeight: FontWeight.w600, fontSize: 16, color: AppColors.whiteColorLight),
  ),
);
