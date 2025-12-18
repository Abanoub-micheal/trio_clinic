import 'package:flutter/cupertino.dart';
import '../../Auth/log_in/log_in_screen.dart';
import '../onboarding_model.dart';

class OnboardingProvider extends ChangeNotifier{


  final PageController controller = PageController();
  final onboardingList = OnboardingModel.onboardingList;
  int currentIndex=0;
  bool isLastPage=false;


  newIndex(int index){

    currentIndex=index;
    if(currentIndex==2){
      isLastPage=true;
    }else{
      isLastPage=false;
    }

    notifyListeners();
  }
  onPrevious(){
    controller.previousPage(
      duration: Duration(milliseconds: 300),
      curve: Curves.ease,
    );
  }
  onNext(context){
    if(isLastPage){
      Navigator.pushReplacementNamed(context,
          LogInScreen.routeName);
    }else{

      controller.nextPage(
          duration: Duration(milliseconds: 300),
    curve: Curves.ease);
    }

  }

}