import 'package:flutter/material.dart';
import 'package:trio_clinic/core/app_sizes/app_sizes.dart';
import '../theme/app_colors.dart';

typedef OnPressed = void Function()?;

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({super.key, required this.onPressed, required this.title, this.outLinedBorder = false});

  final OnPressed onPressed;
  final String title;
  final bool outLinedBorder;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        side: BorderSide(color: Theme.of(context).primaryColor,width: 1.5),
        backgroundColor:outLinedBorder? AppColors.whiteColorLight:AppColors.primaryLight,
        minimumSize: Size(double.infinity, AppSizes.h45),
      ),
      onPressed: onPressed,
      child: Text(
        title,
        style: TextStyle(color: outLinedBorder ? Theme.of(context).primaryColor : AppColors.whiteColorLight),
      ),
    );
  }
}
