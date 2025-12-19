import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trio_clinic/features/home/controller/home_controller.dart';
import 'package:trio_clinic/features/home/widgets/section_header.dart';
import '../../../core/app_sizes/app_sizes.dart';
import 'available_doctor_item.dart';

class SectionAvailableDoctors extends StatelessWidget {
  const SectionAvailableDoctors({super.key});

  @override
  Widget build(BuildContext context) {
    final controller= context.read<HomeController>();
    return Column(
      children: [
        SectionHeader(headline: "Available Doctors", onPressed: () {}),
        SizedBox(
          height: 135,
          child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return AvailableDoctorItem(model: controller.doctorList[index],);
              }, separatorBuilder: (context, index) {
            return SizedBox(width: AppSizes.w10,);
          }, itemCount: controller.doctorList.length),
        )
      ],
    );
  }
}
