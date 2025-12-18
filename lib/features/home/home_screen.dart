import 'package:flutter/material.dart';
import 'package:trio_clinic/core/app_sizes/app_sizes.dart';
import 'package:trio_clinic/core/theme/app_colors.dart';
import 'package:trio_clinic/core/widgets/custom_svg_picture.dart';

import '../../generated/assets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSizes.w24,vertical: AppSizes.h10),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  Row(children: [Text("Hello"), Text(" Laith Mahdi")]),
                  SizedBox(height: AppSizes.h8,),
                  Text("Good Morning", style: Theme.of(context).textTheme.displaySmall),
                ],
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  elevation: 5,
                    shape: CircleBorder()),
                  onPressed: () {
                
              }, child: CustomSvgPicture(pathImage:Assets.imagesNotificationIcon, width: AppSizes.w13, height:
              AppSizes.h16)),
            ],
          ),
        ],
      ),
    );
  }
}
