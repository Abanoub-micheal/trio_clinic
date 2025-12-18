import 'package:flutter/cupertino.dart';

import '../../category/category_screen.dart';
import '../../home/home_screen.dart';
import '../../profile/profile_screen.dart';

class MainLayoutProvider extends ChangeNotifier{

  int currentIndex = 0;
final  List<Widget> screens = [HomeScreen(), CategoryScreen(), ProfileScreen()];

  changeIndex(int index){
    currentIndex=index;
    notifyListeners();

  }





}