import '../../gen/assets.gen.dart';

class OnboardingModel {
  final String imagePath;
  final String title;
  final String desc;

  OnboardingModel({required this.imagePath, required this.title, required this.desc});

  static List<OnboardingModel> onboardingList = [
    OnboardingModel(
      imagePath: Assets.images.onboarding1.path,
      title: "Your Health, Our Priority",
      desc:
          "We look after the well-being of your entire family. Find the right doctor and book an appointment with "
              "complete peace of mind.",
    ),
    OnboardingModel(
      imagePath: Assets.images.onboarding2.path,
      title: "Take Care of Your Loved Ones",
      desc:
          "From pediatrics to general medicine and beyond, manage your whole family's health simply, quickly, and securely.",
    ),
    OnboardingModel(
      imagePath: Assets.images.onboarding3.path,
      title: "Your Family Health Partner",
      desc: "Because your family's health is precious, we put the best healthcare professionals within your reach.",
    ),
  ];
}
