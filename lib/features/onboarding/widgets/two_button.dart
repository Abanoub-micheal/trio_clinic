import 'package:flutter/material.dart';
import 'package:trio_clinic/core/app_sizes/app_sizes.dart';
import 'package:trio_clinic/core/widgets/custom_elevated_button.dart';
import '../../../core/theme/app_colors.dart';

typedef OnPressed = void Function()?;

class TwoButton extends StatelessWidget {
  TwoButton({super.key, required this.onPrevious, required this.onNext, required this.isLastPage});

  final OnPressed onPrevious;
  final OnPressed onNext;
  final bool isLastPage;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: CustomElevatedButton(
            onPressed: onPrevious,
            title:"Previous",
            outLinedBorder: true,
          ),
        ),
        // Expanded(
        //   child: ElevatedButton(onPressed: onPrevious, child: Text("Previous")),
        // ),
        SizedBox(width: AppSizes.w16),
        // Expanded(
        //
        //   child: ElevatedButton(
        //     style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryLight),
        //     onPressed: onNext,
        //     child: Text(isLastPage ? "Get Started" : "Next", style: Theme.of(context).textTheme.displayMedium),
        //   ),
        // ),
        Expanded(
          child: CustomElevatedButton(
            onPressed: onNext,
            title: isLastPage ? "Get Started" : "Next",
            outLinedBorder: false,
          ),
        ),
      ],
    );
  }
}
