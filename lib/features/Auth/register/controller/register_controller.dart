import 'package:flutter/cupertino.dart';

class RegisterController extends ChangeNotifier{




  final TextEditingController fullNameController=TextEditingController();
  final TextEditingController emailController=TextEditingController();
  final TextEditingController phoneNumberController=TextEditingController();
  final TextEditingController passwordController=TextEditingController();
  final TextEditingController confirmPasswordController=TextEditingController();
  GlobalKey<FormState> myKey=GlobalKey<FormState>();




}