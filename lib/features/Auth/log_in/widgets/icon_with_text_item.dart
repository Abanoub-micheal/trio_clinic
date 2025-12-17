import 'package:flutter/material.dart';
import '../../../../core/app_sizes/app_sizes.dart';
import '../../../../core/widgets/custom_svg_picture.dart';


class IconWithTextItem extends StatelessWidget {
  const IconWithTextItem({super.key, required this.imagePath, required this.text});
  final String imagePath;
  final String text;
  @override
  Widget build(BuildContext context) {
    return  Container(
      width: AppSizes.w156,
      padding: EdgeInsets.only(
        left: AppSizes.w16,
        right: AppSizes.w16,
        top: AppSizes.h12,
        bottom: AppSizes.h12,
      ),
      decoration: BoxDecoration(
        border: BoxBorder.all(color: Color(0xFFDADADA)),
        shape: BoxShape.rectangle,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomSvgPicture(
            pathImage:imagePath,
            width: AppSizes.w20,
            height: AppSizes.h20,
          ),
          SizedBox(width: AppSizes.w10),
          Text(text, style: Theme.of(context).textTheme.headlineSmall),
        ],
      ),
    );
  }
}
