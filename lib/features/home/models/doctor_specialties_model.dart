import '../../../gen/assets.gen.dart';

class DoctorSpecialtiesModel{
final   String  title;
final  String imagePath;

  DoctorSpecialtiesModel({required this.title, required this.imagePath});


  static List<DoctorSpecialtiesModel>specialtiesList=[
    DoctorSpecialtiesModel(title: "Dentist", imagePath: Assets.images.toothIcon),
    DoctorSpecialtiesModel(title:"Ophthalmologist", imagePath: Assets.images.eyeIcon),
    DoctorSpecialtiesModel(title: "ENT Specialist", imagePath: Assets.images.earIcon),
    DoctorSpecialtiesModel(title: "Otologist ", imagePath:  Assets.images.nouseIcon),


];
}