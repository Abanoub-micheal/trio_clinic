import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trio_clinic/core/app_sizes/app_sizes.dart';
import 'package:trio_clinic/core/widgets/custom_svg_picture.dart';
import 'package:trio_clinic/features/home/controller/home_controller.dart';
import 'package:trio_clinic/features/home/widgets/section_available_doctors.dart';
import 'package:trio_clinic/features/home/widgets/section_banner_indicator.dart';
import 'package:trio_clinic/features/home/widgets/section_doctor_specialties.dart';
import 'package:trio_clinic/features/home/widgets/section_search.dart';
import '../../gen/assets.gen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<HomeController>(
      create: (context) => HomeController(),
      child: Consumer<HomeController>(
        builder: (context, controller, child) {
          return SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppSizes.w24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          Row(children: [Text("Hello"), Text(" Laith Mahdi")]),
                          SizedBox(height: AppSizes.h8),
                          Text("Good Morning", style: Theme.of(context).textTheme.displaySmall),
                        ],
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(elevation: 5, shape: CircleBorder()),
                        onPressed: () {},
                        child: CustomSvgPicture(
                          pathImage: Assets.images.notificationIcon,
                          width: AppSizes.w13,
                          height: AppSizes.h16,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: AppSizes.h25),
                SectionSearch(),
                SizedBox(height: AppSizes.h25),
                SectionBannerIndicator(),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppSizes.w24),
                  child: Column(
                    children: [
                      SectionDoctorSpecialties(),
                      SizedBox(height: AppSizes.h25),
                      SectionAvailableDoctors(),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
