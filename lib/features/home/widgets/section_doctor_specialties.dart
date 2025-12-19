import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trio_clinic/features/home/controller/home_controller.dart';
import 'package:trio_clinic/features/home/widgets/section_header.dart';
import '../../../core/app_sizes/app_sizes.dart';
import 'doctor_specialties_item.dart';

class SectionDoctorSpecialties extends StatelessWidget {
  const SectionDoctorSpecialties({super.key});

  @override
  Widget build(BuildContext context) {
    final controller= context.read<HomeController>();
    return Column(
      children: [
        SectionHeader(headline: "Doctor Specialties", onPressed: () {}),
        SizedBox(height: AppSizes.h25),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            DoctorSpecialtiesItem( model:controller.specialtiesList[0],),
            SizedBox(width: AppSizes.w31),
            DoctorSpecialtiesItem( model: controller.specialtiesList[1],),
            SizedBox(width: AppSizes.w31),
            DoctorSpecialtiesItem( model: controller.specialtiesList[2],),
            SizedBox(width: AppSizes.w31),
            DoctorSpecialtiesItem( model: controller.specialtiesList[3],),
          ],
        ),
      ],
    );
  }
}
