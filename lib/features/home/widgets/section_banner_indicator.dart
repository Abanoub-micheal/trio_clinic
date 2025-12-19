import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:trio_clinic/features/home/controller/home_controller.dart';
import '../../../core/app_sizes/app_sizes.dart';

class SectionBannerIndicator extends StatelessWidget {
  const SectionBannerIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    final controller=context.read<HomeController>();
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSizes.w24),
          child: CarouselSlider(
            items: controller.carouselImageList,
            options: CarouselOptions(
              onPageChanged: (index, reason) {
                controller.changeCarouselSlideIndex(index);
              },
              pauseAutoPlayInFiniteScroll: true,
              enableInfiniteScroll: false,
              viewportFraction: 1,
              initialPage: 0,
              autoPlay: true,
              autoPlayInterval: Duration(seconds: 4),
              autoPlayCurve: Curves.fastOutSlowIn,
              scrollDirection: Axis.horizontal,
            ),
          ),
        ),
        SizedBox(height: AppSizes.h8),
        AnimatedSmoothIndicator(
          activeIndex: controller.currentIndex,
          count: controller.carouselImageList.length,
          effect: WormEffect(dotWidth: AppSizes.w10, dotHeight: AppSizes.h10),
        ),
      ],
    );
  }
}
