import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trio_clinic/core/features/onboarding/onboarding_screen.dart';

Future<void> main() async {
  await ScreenUtil.ensureScreenSize();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize:Size(375, 812) ,
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          routes: {OnboardingScreen.routeName: (context) => OnboardingScreen()},
          initialRoute: OnboardingScreen.routeName,
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}
