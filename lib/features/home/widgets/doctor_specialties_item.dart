import 'package:flutter/material.dart';
import 'package:trio_clinic/features/home/models/doctor_specialties_model.dart';
import '../../../core/app_sizes/app_sizes.dart';
import '../../../core/widgets/custom_svg_picture.dart';


class DoctorSpecialtiesItem extends StatelessWidget {
  const DoctorSpecialtiesItem({super.key, required this.model});
  final DoctorSpecialtiesModel model;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {

      },
      child: SizedBox(
        width: AppSizes.w56,
        child: Column(
         mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(AppSizes.h10),
              width: AppSizes.w56,
              height: AppSizes.h56,
              decoration: BoxDecoration(color: Color(0xFFFBFBFB), borderRadius: BorderRadius.circular(7)),
              child: CustomSvgPicture(pathImage:model.imagePath, width: AppSizes.w20, height: AppSizes.h25),
            ),
            SizedBox(
              height: AppSizes.h28,
                child: Text(model.title, style: Theme.of(context).textTheme.labelSmall)),
          ],
        ),
      ),
    );
  }
}
