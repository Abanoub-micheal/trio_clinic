import 'package:flutter/cupertino.dart';
import 'package:trio_clinic/features/home/available_doctor_model.dart';
import 'package:trio_clinic/features/home/models/doctor_specialties_model.dart';
import '../../../core/app_sizes/app_sizes.dart';
import '../../../gen/assets.gen.dart';

class HomeController extends ChangeNotifier{


  PageController pageController=PageController();
  int currentIndex=0;
  List<Widget> carouselImageList=[
    ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Assets.images.banner.image(fit: BoxFit.fill, width: AppSizes.w326, height: AppSizes.h145),
    ),
    ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Assets.images.banner2.image(fit: BoxFit.fill, width: AppSizes.w326, height: AppSizes.h145),
    ),
    ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Assets.images.banner3.image(fit: BoxFit.fill, width: AppSizes.w326, height: AppSizes.h145),
    ),

  ];
  List<AvailableDoctorModel>doctorList=AvailableDoctorModel.doctorList;
List<DoctorSpecialtiesModel>specialtiesList= DoctorSpecialtiesModel.specialtiesList;

  void changeCarouselSlideIndex(int index){
    currentIndex=index;

    notifyListeners();

  }






}