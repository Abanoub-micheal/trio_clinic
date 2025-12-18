import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:trio_clinic/core/app_sizes/app_sizes.dart';
import 'package:trio_clinic/features/onboarding/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  static const String routeName = "splash";

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
   initState()  {
    super.initState();
   Future.delayed(Duration(seconds: 5),() {
     Navigator.pushReplacementNamed(context, OnboardingScreen.routeName);
   },);

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Lottie.network("https://lottie.host/302142fd-e851-4573-ad72-10a8df9e8aa7/chbYMYGBeB.json",
          width: AppSizes.w200,
          height: AppSizes.h200,
          animate: true,

        ),
      ),
    );
  }
}
