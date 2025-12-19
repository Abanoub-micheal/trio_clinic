import 'package:flutter/material.dart';
import 'package:trio_clinic/features/home/available_doctor_model.dart';
import '../../../core/app_sizes/app_sizes.dart';

class AvailableDoctorItem extends StatelessWidget {
  const AvailableDoctorItem({super.key, required this.model});

  final AvailableDoctorModel model;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: AlignmentGeometry.bottomCenter,
      children: [
        Container(
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
          width: 129,
          height: 135,
          child: model.image,
        ),
        Container(
          width: 129,
          height: 44,
          decoration: BoxDecoration(
            color: Color(0XFF1E252D).withAlpha(100),
            borderRadius: BorderRadius.only(bottomRight: Radius.circular(10), bottomLeft: Radius.circular(10)),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(model.doctorName, style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.white)),
              Text(
                model.specialization,
                style: TextStyle(fontSize: AppSizes.sp11, color: Theme.of(context).primaryColor),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
