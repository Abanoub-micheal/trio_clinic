import 'package:flutter/cupertino.dart';
import '../../gen/assets.gen.dart';

class AvailableDoctorModel{
final   Widget  image;
final String doctorName;
final String specialization;

  AvailableDoctorModel({required this.image, required this.doctorName, required this.specialization});

static  List<AvailableDoctorModel> doctorList=[
    AvailableDoctorModel(image: Assets.images.doc1.image(fit: BoxFit.fill), doctorName:"Dr.Mina Ashraf" , specialization:
    "Dent"
        "ist"),
    AvailableDoctorModel(image: Assets.images.doc2.image(fit: BoxFit.fill), doctorName: "Dr. Noble Thorme", specialization: "Otologist"),
    AvailableDoctorModel(image: Assets.images.doc3.image(fit: BoxFit.fill), doctorName: "Dr. smith", specialization: "Ent specialist"),
    AvailableDoctorModel(image: Assets.images.doc4.image(fit: BoxFit.fill), doctorName: "Dr.john", specialization: "Dentist"),
    AvailableDoctorModel(image: Assets.images.doc5.image(fit: BoxFit.fill), doctorName: "Dr.tony", specialization: "Dentist"),

  ];






}