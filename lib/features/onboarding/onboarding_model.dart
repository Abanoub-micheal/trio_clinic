import '../../generated/assets.dart';

class OnboardingModel {
  final String imagePath;
  final String title;
  final String desc;

  OnboardingModel({required this.imagePath, required this.title, required this.desc});

  static List<OnboardingModel> onboardingList = [
    OnboardingModel(
      imagePath: Assets.imagesOnboarding1,
      title: "Your Health, Our Priority",
      desc:
          "We look after the well-being of your entire family. Find the right doctor and book an appointment with "
              "complete peace of mind.",
    ),
    OnboardingModel(
      imagePath: Assets.imagesOnboarding2,
      title: "Take Care of Your Loved Ones",
      desc:
          "From pediatrics to general medicine and beyond, manage your whole family's health simply, quickly, and securely.",
    ),
    OnboardingModel(
      imagePath: Assets.imagesOnboarding3,
      title: "Your Family Health Partner",
      desc: "Because your family's health is precious, we put the best healthcare professionals within your reach.",
    ),
  ];
}
