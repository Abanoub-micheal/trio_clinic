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
    titleLarge: TextStyle(fontWeight: FontWeight.w600, fontSize:AppSizes.sp24, color: AppColors.blackColorLight),
    headlineLarge: TextStyle(fontWeight: FontWeight.w700, fontSize:AppSizes.sp20, color: AppColors.blackColorLight),
    displayMedium:  TextStyle(fontWeight: FontWeight.w600, fontSize:AppSizes.sp16, color: AppColors.whiteColorLight),
    displaySmall:  TextStyle(fontWeight: FontWeight.w400, fontSize:AppSizes.sp14, color: AppColors.greyColorLight),
   headlineSmall:  TextStyle(fontWeight: FontWeight.w400, fontSize: AppSizes.sp14, color: AppColors.blackColorLight),
    titleSmall: TextStyle(fontWeight: FontWeight.w600, fontSize: AppSizes.sp14, color: AppColors.blackColorLight),
    bodySmall: TextStyle(fontWeight: FontWeight.w600, fontSize: AppSizes.sp13, color: AppColors.primaryLight),
labelSmall:  TextStyle(fontWeight: FontWeight.w600, fontSize:AppSizes.sp10, color: Color(0xFF808E92)),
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
