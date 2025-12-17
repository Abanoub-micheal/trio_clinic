import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:trio_clinic/core/app_sizes/app_sizes.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  static const String routeName = "splash";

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
