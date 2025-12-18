import 'package:flutter/material.dart';
import 'package:trio_clinic/core/theme/app_colors.dart';
import '../app_sizes/app_sizes.dart';

final lightTheme = ThemeData(
  textSelectionTheme: TextSelectionThemeData(
    selectionHandleColor:AppColors.primaryLight ,
    selectionColor: AppColors.primaryLight
  ),
  fontFamily: "NotoSerif",
  primaryColor: AppColors.primaryLight,
  textTheme: TextTheme(
    titleLarge: TextStyle(fontWeight: FontWeight.w600, fontSize: 24, color: AppColors.blackColorLight),
    headlineLarge: TextStyle(fontWeight: FontWeight.w700, fontSize: 20, color: AppColors.blackColorLight),
    displaySmall:  TextStyle(fontWeight: FontWeight.w400, fontSize: 14, color: AppColors.greyColorLight),
   headlineSmall:  TextStyle(fontWeight: FontWeight.w400, fontSize: 14, color: AppColors.blackColorLight),
    displayMedium:  TextStyle(fontWeight: FontWeight.w600, fontSize: 16, color: AppColors.whiteColorLight),
  ),
  inputDecorationTheme: InputDecorationThemeData(
    disabledBorder:OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSizes.r10),
        borderSide: BorderSide(
            color: Color(0xFFDADADA),
            width: 2
        ) ),
    border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSizes.r10),
        borderSide: BorderSide(
            color:Color(0xFFDADADA),
            width: 2
        ) ),
    enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSizes.r10),
        borderSide: BorderSide(
            color: Color(0xFFDADADA),
            width: 2
        ) ),
    focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSizes.r10),
        borderSide: BorderSide(
            color: Color(0xFFDADADA),
            width: 2
        ) ),
  ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      selectedIconTheme:IconThemeData(
        size: 24,
      ) ,
      type:BottomNavigationBarType.values.first,
      selectedItemColor: AppColors.primaryLight,
      unselectedItemColor:AppColors.greyColorLight.withAlpha(128),
      showUnselectedLabels: false,



),
   splashColor: Colors.transparent,
  highlightColor: Colors.grey.withAlpha(100)
);
