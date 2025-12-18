import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trio_clinic/core/theme/light_theme.dart';
import 'package:trio_clinic/features/main_layout/main_layout_screen.dart';
import 'features/Auth/log_in/log_in_screen.dart';
import 'features/Auth/register/register_screen.dart';
import 'features/onboarding/onboarding_screen.dart';
import 'features/splash/splash_screen.dart';

Future<void> main() async {
  await ScreenUtil.ensureScreenSize();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          theme: lightTheme,
          routes: {
            SplashScreen.routeName: (context) => SplashScreen(),
           OnboardingScreen.routeName: (context) => OnboardingScreen(),
            LogInScreen.routeName:(context) => LogInScreen(),
            RegisterScreen.routeName:(context) => RegisterScreen(),
            MainLayoutScreen.routeName:(context)=>MainLayoutScreen(),

          },
          initialRoute:  MainLayoutScreen.routeName,
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}
