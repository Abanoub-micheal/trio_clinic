import 'package:flutter/material.dart';
import '../../../core/app_sizes/app_sizes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/custom_svg_picture.dart';
import '../../../gen/assets.gen.dart';

class SectionSearch extends StatelessWidget {
  const SectionSearch({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSizes.h20),
      child: Row(
        children: [
          SizedBox(
            width: AppSizes.w270,
            height: AppSizes.h48,
            child: TextFormField(
              cursorColor: AppColors.blackColorLight,
              decoration: InputDecoration(
                hintText: "Find the right doctor for you",
                hintStyle: Theme.of(context).textTheme.displaySmall,
                prefixIcon: Container(
                  padding: EdgeInsets.all(10),
                  child: CustomSvgPicture(
                    pathImage: Assets.images.stethoscopeIcon,
                    width: AppSizes.w17,
                    height: AppSizes.h18,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: AppSizes.w8),
          GestureDetector(
            onTap: () {

            },
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Theme.of(context).primaryColor,
              ),
              padding: EdgeInsets.all(AppSizes.w10),
              width: AppSizes.w49,
              height: AppSizes.h48,
              child: CustomSvgPicture(
                pathImage: Assets.images.categoryIcon,
                width: AppSizes.w19,
                height: AppSizes.h18,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
