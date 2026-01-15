import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:receipt_sync/services/subsciption_service.dart';

import '../../utils/assets.dart';
import '../../utils/screen_tracker.dart';
import '../onboarding_screens/how_trial_works_page.dart';

class TryForScreen extends StatefulWidget {
  const TryForScreen({super.key});

  @override
  State<TryForScreen> createState() => _TryForScreenState();
}



class _TryForScreenState extends State<TryForScreen> {


  @override
  void initState() {
    ScreenTracker.start(Get.currentRoute);
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    ScreenTracker.stop(Get.currentRoute);
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: Text(
                  "We want you to try ReceiptSync for free",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black, fontSize: Get.height * 0.03, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 12),
              //
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Image.asset(AppAssets.tryForImg, height: Get.height * 0.5),
                ),
              ),
              const SizedBox(height: 18),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: Text(
                  "✓ No Commitment - Cancel Anytime",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black, fontSize: Get.height * 0.019, fontWeight: FontWeight.bold),
                ),
              ),

              // Carousel
              // Expanded(
              //   child: CarouselSlider.builder(
              //     carouselController: _carouselController,
              //     itemCount: _slides.length,
              //     itemBuilder: (context, index, realIndex) {
              //       final slide = _slides[index];
              //       return _OnboardingSlide(data: slide);
              //     },
              //     options: CarouselOptions(
              //       viewportFraction: 1.0,
              //       enableInfiniteScroll: false,
              //       enlargeCenterPage: false,
              //       height: Get.height * 0.6,
              //       onPageChanged: (index, reason) {
              //         setState(() {
              //           _currentIndex = index;
              //         });
              //       },
              //     ),
              //   ),
              // ),

              // Dots indicator
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.center,
              //   children: List.generate(
              //     _slides.length,
              //     (index) => Padding(
              //       padding: const EdgeInsets.symmetric(horizontal: 4),
              //       child: _Dot(active: index == _currentIndex),
              //     ),
              //   ),
              // ),
              const SizedBox(height: 24),
              // Continue button
              Container(
                width: double.infinity,
                height: 50,
                // margin: EdgeInsets.symmetric(horizontal: 15),
                child: ElevatedButton(
                  // style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                  onPressed: () => Get.to(() => TrialTimelinePage()),
                  child: Text(
                    'Start Free Trial',
                    // _currentIndex == _slides.length - 1 ? 'Get Started' : 'Continue',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white),
                  ),
                ),
              ),

              // signin
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Just ${SubscriptionService.instance.products.firstWhereOrNull((e) => e.id.contains('monthly'))?.price ?? "0"} per month",
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                  ),
                ],
              ),

              const SizedBox(height: 18),
            ],
          ),
        ),
      ),
    );
  }
}
