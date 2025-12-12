import 'package:flutter/material.dart' hide CarouselController;
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:receipt_sync/screens/auth/login_screen.dart';
import 'package:receipt_sync/screens/onboarding_screens/ques_ans_page.dart';
import 'package:receipt_sync/utils/global.dart';
import 'package:receipt_sync/utils/shared_prefs.dart';

import '../../utils/assets.dart';
import '../../utils/constants.dart';
import '../bottomNavBar/bottom_nav_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  State<OnboardingScreen> createState() =>
      _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final CarouselSliderController _carouselController = CarouselSliderController();
  int _currentIndex = 0;

  final List<_OnboardingData> _slides = const [
    _OnboardingData(
      title: 'Scan, Extract, Organize',
      description:
      'Snap a photo and let Al do the work. Your receipts, perfectly organized in seconds.',
      assetPath: AppAssets.onBoarding1Ic,
      circleColor: Color(0xFFFFA726), // orange
    ),
    // _OnboardingData(
    //   title: 'Al Extracts Everything',
    //   description:
    //   'No more manual typing. Our Al automatically extracts vendor, date, amount, tax, and category from every receipt.',
    //   assetPath: AppAssets.onBoarding2Ic,
    //   circleColor: Color(0xFF4FC3F7), // light blue
    // ),
    _OnboardingData(
      title: 'Syncs to Your Google Sheet',
      description:
      'Your receipts appear instantly in your Google Sheet. Real-time sync, no manual exports needed.',
      assetPath:AppAssets.onBoarding3Ic,
      circleColor: Color(0xFF81C784),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(statusBarColor: Colors.transparent, statusBarIconBrightness: Brightness.dark));
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Skip
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: _handleSkip,
                  child: const Text(
                    'Skip',
                    style: TextStyle(
                      fontSize: 16,
                      color: Color(0xFF6C3DF4),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            // Carousel
            Expanded(
              child: CarouselSlider.builder(
                carouselController: _carouselController,
                itemCount: _slides.length,
                itemBuilder: (context, index, realIndex) {
                  final slide = _slides[index];
                  return _OnboardingSlide(data: slide);
                },
                options: CarouselOptions(
                  viewportFraction: 1.0,
                  enableInfiniteScroll: false,
                  enlargeCenterPage: false,height: Get.height*0.6,
                  onPageChanged: (index, reason) {
                    setState(() {
                      _currentIndex = index;
                    });
                  },
                ),
              ),
            ),

            // Dots indicator
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _slides.length,
                    (index) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: _Dot(active: index == _currentIndex),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Continue button
            Container(
              width: double.infinity,
              height: 50,
              margin: EdgeInsets.symmetric(horizontal: 15),
              child: ElevatedButton(
                onPressed: _handleContinue,
                child: Text(
                  _currentIndex == _slides.length - 1
                      ? 'Get Started'
                      : 'Continue',
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: Colors.white
                  ),
                ),
              ),
            ),

            const SizedBox(height: 28),
          ],
        ),
      ),
    );
  }

  void _handleSkip() {
    final box = GetStorage();
    box.write(AppConstants.onBoarding, true);

    // MySharedPref.saveBooleanValue(AppConstants.onBoarding, true);
    // Get.offAll(()=>BottomNavScreen());
    Get.to(()=>QuesAnsPage());
  }

  void _handleContinue() {
    if (_currentIndex < _slides.length - 1) {
      _carouselController.nextPage();
    } else {
      // Last slide -> finish onboarding
      _handleSkip();
    }
  }
}

class _OnboardingData {
  final String title;
  final String description;
  final String assetPath;
  final Color circleColor;

  const _OnboardingData({
    required this.title,
    required this.description,
    required this.assetPath,
    required this.circleColor,
  });
}

class _OnboardingSlide extends StatelessWidget {
  final _OnboardingData data;

  const _OnboardingSlide({Key? key, required this.data}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
         Image.asset(data.assetPath,height: Get.height*0.3),
          const SizedBox(height: 16),

          // Title
          Text(
            data.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: AppColors.primary
            ),
          ),

          const SizedBox(height: 12),

          // Description
          Text(
            data.description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 15,
              height: 1.4,
              color: Color(0xFF6E6E6E),
            ),
          ),
        ],
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  final bool active;

  const _Dot({Key? key, required this.active}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: active ? 10 : 8,
      height: active ? 10 : 8,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color:
        active ? const Color(0xFF6C3DF4) : const Color(0xFFD0D0D0),
      ),
    );
  }
}
