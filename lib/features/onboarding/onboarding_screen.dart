import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:trio_clinic/core/app_sizes/app_sizes.dart';
import 'package:trio_clinic/core/theme/app_colors.dart';
import 'package:trio_clinic/core/widgets/custom_elevated_button.dart';
import 'package:trio_clinic/features/onboarding/controller/onboarding_provider.dart';
import 'package:trio_clinic/features/onboarding/widgets/two_button.dart';

class OnboardingScreen extends StatelessWidget {
  static const String routeName = "onboarding";

  OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<OnboardingProvider>(
      create: (context) => OnboardingProvider(),
      child: Scaffold(
        body: Consumer<OnboardingProvider>(
          builder: (context, provider, child) {
            return PageView.builder(
              onPageChanged: (index) {
                provider.newIndex(index);
              },
              controller: provider.controller,
              itemCount: provider.onboardingList.length,
              itemBuilder: (context, index) {
                return Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(provider.onboardingList[index].imagePath),
                      fit: BoxFit.fitHeight,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        width: double.infinity,
                        height: AppSizes.h364,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(AppSizes.r25),
                            topLeft: Radius.circular(AppSizes.r25),
                          ),
                          color: Colors.white,
                        ),
                        child: SingleChildScrollView(
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: AppSizes.h54, horizontal: AppSizes.w22),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  provider.onboardingList[index].title,
                                  style: Theme.of(context).textTheme.headlineLarge,
                                ),
                                SizedBox(height: AppSizes.h15),
                                Text(
                                  provider.onboardingList[index].desc,
                                  style: Theme.of(context).textTheme.displaySmall,
                                  textAlign: TextAlign.center,
                                ),
                                SizedBox(height: AppSizes.h44),
                                SmoothPageIndicator(
                                  controller: provider.controller,
                                  count: provider.onboardingList.length,
                                  effect: WormEffect(
                                    spacing: 10,
                                    radius: 4.0,
                                    dotWidth: AppSizes.w10,
                                    dotHeight: 10,
                                    strokeWidth: 1.5,
                                    dotColor: AppColors.greyColorLight.withAlpha(50),
                                    activeDotColor: Theme.of(context).primaryColor,
                                  ),
                                ),
                                SizedBox(height: AppSizes.h44),
                                // provider.currentIndex != 0
                                //     ? TwoButton(
                                //         onPrevious: () {
                                //           provider.onPrevious();
                                //         },
                                //         onNext: () {
                                //           provider.onNext(context);
                                //        /// todo in database  onboardingView=true to don't come again in oboarding
                                //         },
                                //         isLastPage: provider.isLastPage,
                                //       )
                                //     : CustomElevatedButton(
                                //         title: "Next",
                                //         onPressed: () {
                                //           provider.onNext(context);
                                //         },
                                //       ),
                                provider.currentIndex != 0
                                    ? TwoButton(
                                        onPrevious: () {
                                          provider.onPrevious();
                                        },
                                        onNext: () {
                                          provider.onNext(context);
                                       /// todo in database  onboardingView=true to don't come again in oboarding
                                        },
                                        isLastPage: provider.isLastPage,
                                      )
                                    : CustomElevatedButton(
                                        title: "Next",
                                        onPressed: () {
                                          provider.onNext(context);
                                        },
                                      ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
