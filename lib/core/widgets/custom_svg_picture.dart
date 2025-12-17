import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomSvgPicture extends StatelessWidget {
  const CustomSvgPicture({super.key, required this.pathImage, required this.width, required this.height});
 final String pathImage;
 final double width;
 final double height;
  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(pathImage,height: height,width:width ,);
  }
}
