import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

typedef OnPressed = void Function()?;

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({super.key,required this.onPressed, required this.title});

  final OnPressed onPressed;
final  String title;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(

          backgroundColor: AppColors.primaryLight, minimumSize: Size(double.infinity, 45)),
      onPressed: onPressed,
      child: Text("Next", style: Theme.of(context).textTheme.displayMedium),
    );
  }
}
