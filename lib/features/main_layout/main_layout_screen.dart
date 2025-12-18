import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trio_clinic/core/app_sizes/app_sizes.dart';
import 'package:trio_clinic/features/main_layout/controller/main_layout_provider.dart';
import '../../core/theme/app_colors.dart';

class MainLayoutScreen extends StatelessWidget {
  static const String routeName = 'main-layout';

  MainLayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<MainLayoutProvider>(
      create: (context) => MainLayoutProvider(),
      child: Consumer<MainLayoutProvider>(
        builder: (context, controller, child) {
          return Scaffold(
            body: SafeArea(child: controller.screens[controller.currentIndex]),
            bottomNavigationBar: BottomNavigationBar(
              selectedFontSize:AppSizes.sp12 ,
              iconSize: AppSizes.sp26,
              currentIndex: controller.currentIndex,
              onTap: (index) {
                controller.changeIndex(index);
              },
              items: [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
                BottomNavigationBarItem(icon: Icon(Icons.calendar_today_outlined), label: "Category"),
                BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
              ],
            ),
          );
        },
      ),
    );
  }
}
