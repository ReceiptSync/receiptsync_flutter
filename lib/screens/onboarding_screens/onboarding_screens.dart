// import 'package:carousel_slider/carousel_slider.dart';
// import 'package:flutter/material.dart' hide CarouselController;
// import 'package:flutter/services.dart';
// import 'package:get/get.dart';
// import 'package:get_storage/get_storage.dart';
// import 'package:receipt_sync/screens/onboarding_screens/ques_ans_page.dart';
// import 'package:receipt_sync/utils/global.dart';
// import 'package:video_player/video_player.dart';
// import '../../utils/assets.dart';
// import '../../utils/constants.dart';
// import '../auth/login_screen.dart';
//
// class OnboardingScreen extends StatefulWidget {
//   const OnboardingScreen({Key? key}) : super(key: key);
//
//   @override
//   State<OnboardingScreen> createState() => _OnboardingScreenState();
// }
//
// class _OnboardingScreenState extends State<OnboardingScreen> {
//   final CarouselSliderController _carouselController = CarouselSliderController();
//   int _currentIndex = 0;
//   late VideoPlayerController _controller;
//
//   final List<_OnboardingData> _slides = const [
//     _OnboardingData(
//       title: 'Scan, Extract, Organize',
//       description: 'Snap a photo and let Al do the work. Your receipts, perfectly organized in seconds.',
//       assetPath: AppAssets.onBoarding1Ic,
//       circleColor: Color(0xFFFFA726), // orange
//     ),
//     // _OnboardingData(
//     //   title: 'Al Extracts Everything',
//     //   description:
//     //   'No more manual typing. Our Al automatically extracts vendor, date, amount, tax, and category from every receipt.',
//     //   assetPath: AppAssets.onBoarding2Ic,
//     //   circleColor: Color(0xFF4FC3F7), // light blue
//     // ),
//     _OnboardingData(
//       title: 'Syncs to Your Google Sheet',
//       description: 'Your receipts appear instantly in your Google Sheet. Real-time sync, no manual exports needed.',
//       assetPath: AppAssets.onBoarding3Ic,
//       circleColor: Color(0xFF81C784),
//     ),
//   ];
//
//   @override
//   void initState() {

//     super.initState();
//     _controller = VideoPlayerController.asset(AppAssets.getStartedVid4)
//       ..initialize().then((_) {
//         _controller.play();
//         _controller.setLooping(true);
//         // Ensure the first frame is shown after the video is initialized, even before the play button has been pressed.
//         setState(() {});
//       });
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(statusBarColor: Colors.transparent, statusBarIconBrightness: Brightness.dark));
//     return Scaffold(
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14),
//           child: Column(
//             children: [
//               // // Skip
//               // Row(
//               //   mainAxisAlignment: MainAxisAlignment.end,
//               //   children: [
//               //     // TextButton(
//               //     //   onPressed: _handleSkip,
//               //     //   child: const Text(
//               //     //     'Skip',
//               //     //     style: TextStyle(fontSize: 16, color: Color(0xFF6C3DF4), fontWeight: FontWeight.w500),
//               //     //   ),
//               //     // ),
//               //     ElevatedButton(
//               //       style: ElevatedButton.styleFrom(
//               //         backgroundColor: Colors.white,
//               //         padding: EdgeInsets.all(8),
//               //         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//               //       ),
//               //       onPressed: () {},
//               //       child: Row(
//               //         spacing: 4,
//               //         children: [
//               //           Image.asset(AppAssets.engIc, height: 24),
//               //           Text(
//               //             "EN",
//               //             style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16),
//               //           ),
//               //         ],
//               //       ),
//               //     ),
//               //   ],
//               // ),
//
//               //
//               Expanded(
//                 child: ClipRRect(
//                   borderRadius: BorderRadius.circular(50),
//                   child: AspectRatio(aspectRatio: _controller.value.aspectRatio, child: VideoPlayer(_controller)),
//                   // child: Image.asset(AppAssets.onboardingGif, height: Get.height * 0.5),
//                 ),
//               ),
//               // Expanded(
//               //   child: Stack(
//               //     alignment: Alignment.center,
//               //     // fit: StackFit.expand,
//               //     children: [
//               //       Expanded(
//               //         child: ClipRRect(
//               //           borderRadius: BorderRadius.circular(46),
//               //           child: AspectRatio(aspectRatio: _controller.value.aspectRatio, child: VideoPlayer(_controller)),
//               //           // child: Image.asset(AppAssets.onboardingGif, height: Get.height * 0.5),
//               //         ),
//               //       ),
//               //       Container(
//               //         width: _controller.value.size.width,
//               //         height: _controller.value.size.height,
//               //         decoration: BoxDecoration(
//               //           border: Border.symmetric(
//               //             horizontal: BorderSide(width: _controller.value.size.width * 0.07, color: Colors.white),
//               //             vertical: BorderSide(width: _controller.value.size.height * 0.3, color: Colors.white),
//               //           ),
//               //           borderRadius: BorderRadius.circular(45),
//               //           color: Colors.transparent,
//               //         ),
//               //       ),
//               //       Container(
//               //         margin: EdgeInsets.symmetric(vertical: _controller.value.size.width * 0.06, horizontal: _controller.value.size.height * 0.29),
//               //         width: _controller.value.size.width,
//               //         height: _controller.value.size.height,
//               //         decoration: BoxDecoration(
//               //           border: Border.all(color: Colors.white),
//               //           borderRadius: BorderRadius.circular(45),
//               //           color: Colors.transparent,
//               //         ),
//               //       ),
//               //     ],
//               //   ),
//               // ),
//               const SizedBox(height: 18),
//               Padding(
//                 padding: EdgeInsets.symmetric(horizontal: Get.width * 0.12),
//                 child: Text(
//                   "Receipt tracking made easy",
//                   textAlign: TextAlign.center,
//                   style: TextStyle(color: Colors.black, fontSize: Get.height * 0.036, fontWeight: FontWeight.bold),
//                 ),
//               ),
//
//               // Carousel
//               // Expanded(
//               //   child: CarouselSlider.builder(
//               //     carouselController: _carouselController,
//               //     itemCount: _slides.length,
//               //     itemBuilder: (context, index, realIndex) {
//               //       final slide = _slides[index];
//               //       return _OnboardingSlide(data: slide);
//               //     },
//               //     options: CarouselOptions(
//               //       viewportFraction: 1.0,
//               //       enableInfiniteScroll: false,
//               //       enlargeCenterPage: false,
//               //       height: Get.height * 0.6,
//               //       onPageChanged: (index, reason) {
//               //         setState(() {
//               //           _currentIndex = index;
//               //         });
//               //       },
//               //     ),
//               //   ),
//               // ),
//
//               // Dots indicator
//               // Row(
//               //   mainAxisAlignment: MainAxisAlignment.center,
//               //   children: List.generate(
//               //     _slides.length,
//               //     (index) => Padding(
//               //       padding: const EdgeInsets.symmetric(horizontal: 4),
//               //       child: _Dot(active: index == _currentIndex),
//               //     ),
//               //   ),
//               // ),
//               const SizedBox(height: 24),
//
//               // Continue button
//               Container(
//                 width: double.infinity,
//                 height: 50,
//                 // margin: EdgeInsets.symmetric(horizontal: 15),
//                 child: ElevatedButton(
//                   // style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
//                   onPressed: _handleSkip,
//                   child: Text(
//                     'Get Started',
//                     // _currentIndex == _slides.length - 1 ? 'Get Started' : 'Continue',
//                     style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white),
//                   ),
//                 ),
//               ),
//
//               // signin
//               const SizedBox(height: 14),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text("Already have an account ? "),
//                   InkWell(
//                     onTap: () => Get.to(() => LoginScreen(from: "login")),
//                     child: Text(
//                       "Sign In",
//                       style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700),
//                     ),
//                   ),
//                 ],
//               ),
//
//               const SizedBox(height: 18),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   // @override
//   // Widget build(BuildContext context) {
//   //   SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(statusBarColor: Colors.transparent, statusBarIconBrightness: Brightness.dark));
//   //   return Scaffold(
//   //     body: SafeArea(
//   //       child: Column(
//   //         children: [
//   //           // Skip
//   //           Row(
//   //             mainAxisAlignment: MainAxisAlignment.end,
//   //             children: [
//   //               TextButton(
//   //                 onPressed: _handleSkip,
//   //                 child: const Text(
//   //                   'Skip',
//   //                   style: TextStyle(
//   //                     fontSize: 16,
//   //                     color: Color(0xFF6C3DF4),
//   //                     fontWeight: FontWeight.w500,
//   //                   ),
//   //                 ),
//   //               ),
//   //             ],
//   //           ),
//   //
//   //           const SizedBox(height: 8),
//   //
//   //           // Carousel
//   //           Expanded(
//   //             child: CarouselSlider.builder(
//   //               carouselController: _carouselController,
//   //               itemCount: _slides.length,
//   //               itemBuilder: (context, index, realIndex) {
//   //                 final slide = _slides[index];
//   //                 return _OnboardingSlide(data: slide);
//   //               },
//   //               options: CarouselOptions(
//   //                 viewportFraction: 1.0,
//   //                 enableInfiniteScroll: false,
//   //                 enlargeCenterPage: false,height: Get.height*0.6,
//   //                 onPageChanged: (index, reason) {
//   //                   setState(() {
//   //                     _currentIndex = index;
//   //                   });
//   //                 },
//   //               ),
//   //             ),
//   //           ),
//   //
//   //           // Dots indicator
//   //           Row(
//   //             mainAxisAlignment: MainAxisAlignment.center,
//   //             children: List.generate(
//   //               _slides.length,
//   //                   (index) => Padding(
//   //                 padding: const EdgeInsets.symmetric(horizontal: 4),
//   //                 child: _Dot(active: index == _currentIndex),
//   //               ),
//   //             ),
//   //           ),
//   //
//   //           const SizedBox(height: 24),
//   //
//   //           // Continue button
//   //           Container(
//   //             width: double.infinity,
//   //             height: 50,
//   //             margin: EdgeInsets.symmetric(horizontal: 15),
//   //             child: ElevatedButton(
//   //               onPressed: _handleContinue,
//   //               child: Text(
//   //                 _currentIndex == _slides.length - 1
//   //                     ? 'Get Started'
//   //                     : 'Continue',
//   //                 style: const TextStyle(
//   //                   fontSize: 17,
//   //                   fontWeight: FontWeight.w600,
//   //                   color: Colors.white
//   //                 ),
//   //               ),
//   //             ),
//   //           ),
//   //
//   //           const SizedBox(height: 28),
//   //         ],
//   //       ),
//   //     ),
//   //   );
//   // }
//
//   void _handleSkip() {
//     final box = GetStorage();
//     box.write(AppConstants.onBoarding, true);
//
//     // MySharedPref.saveBooleanValue(AppConstants.onBoarding, true);
//     // Get.offAll(()=>BottomNavScreen());
//     Get.to(() => QuesAnsPage());
//   }
//
//   void _handleContinue() {
//     if (_currentIndex < _slides.length - 1) {
//       _carouselController.nextPage();
//     } else {
//       // Last slide -> finish onboarding
//       _handleSkip();
//     }
//   }
// }
//
// class _OnboardingData {
//   final String title;
//   final String description;
//   final String assetPath;
//   final Color circleColor;
//
//   const _OnboardingData({required this.title, required this.description, required this.assetPath, required this.circleColor});
// }
//
// class _OnboardingSlide extends StatelessWidget {
//   final _OnboardingData data;
//
//   const _OnboardingSlide({Key? key, required this.data}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 15),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Image.asset(data.assetPath, height: Get.height * 0.3),
//           const SizedBox(height: 16),
//
//           // Title
//           Text(
//             data.title,
//             textAlign: TextAlign.center,
//             style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.primary),
//           ),
//
//           const SizedBox(height: 12),
//
//           // Description
//           Text(
//             data.description,
//             textAlign: TextAlign.center,
//             style: const TextStyle(fontSize: 15, height: 1.4, color: Color(0xFF6E6E6E)),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class _Dot extends StatelessWidget {
//   final bool active;
//
//   const _Dot({Key? key, required this.active}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return AnimatedContainer(
//       duration: const Duration(milliseconds: 200),
//       width: active ? 10 : 8,
//       height: active ? 10 : 8,
//       decoration: BoxDecoration(shape: BoxShape.circle, color: active ? const Color(0xFF6C3DF4) : const Color(0xFFD0D0D0)),
//     );
//   }
// }

// working
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart' hide CarouselController;
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:receipt_sync/screens/onboarding_screens/ques_ans_page.dart';
import 'package:receipt_sync/utils/global.dart';
import 'package:video_player/video_player.dart';
import '../../utils/assets.dart';
import '../../utils/constants.dart';
import '../../utils/screen_tracker.dart';
import '../auth/login_screen.dart';
import 'onboarding_screens.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final CarouselSliderController _carouselController = CarouselSliderController();
  int _currentIndex = 0;
  // late VideoPlayerController _controller;

  final List<_OnboardingData> _slides = const [
    _OnboardingData(
      title: 'Scan, Extract, Organize',
      description: 'Snap a photo and let Al do the work. Your receipts, perfectly organized in seconds.',
      assetPath: AppAssets.onBoarding1Ic,
      circleColor: Color(0xFFFFA726), // orange
    ),

    _OnboardingData(
      title: 'Syncs to Your Google Sheet',
      description: 'Your receipts appear instantly in your Google Sheet. Real-time sync, no manual exports needed.',
      assetPath: AppAssets.onBoarding3Ic,
      circleColor: Color(0xFF81C784),
    ),
  ];

  @override
  void initState() {
   ScreenTracker.start(Get.currentRoute);
    super.initState();
    // _controller = VideoPlayerController.asset(AppAssets.getStartedVid4)
    //   ..initialize().then((_) {
    //     _controller.play();
    //     _controller.setLooping(true);
    //     // Ensure the first frame is shown after the video is initialized, even before the play button has been pressed.
    //     setState(() {});
    //   });
  }

  @override
  void dispose() {
    // _controller.dispose();
    ScreenTracker.stop(Get.currentRoute);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(statusBarColor: Colors.transparent, statusBarIconBrightness: Brightness.dark),
    );
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14),
          child: Column(
            children: [
              const SizedBox(height: 18),
              Center(
                child: ClipRRect(
                  // borderRadius: BorderRadius.circular(50),
                  // child: AspectRatio(aspectRatio: _controller.value.aspectRatio, child: VideoPlayer(_controller)),
                  child: Image.asset(AppAssets.getStarted, height: Get.height * 0.55),
                ),
              ),
              const SizedBox(height: 18),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: Get.width * 0.12),
                child: Text(
                  "Receipt tracking made easy",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black, fontSize: Get.height * 0.036, fontWeight: FontWeight.bold),
                ),
              ),

              const SizedBox(height: 24),

              // Continue button
              Container(
                width: double.infinity,
                height: 50,
                // margin: EdgeInsets.symmetric(horizontal: 15),
                child: ElevatedButton(
                  // style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
                  onPressed: _handleSkip,
                  child: Text(
                    'Get Started',
                    // _currentIndex == _slides.length - 1 ? 'Get Started' : 'Continue',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600,fontFamily: myFontFamily, color: Colors.white),
                  ),
                ),
              ),

              // signin
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Already have an account ? "),
                  InkWell(
                    onTap: () => Get.to(() => LoginScreen(from: "login")),
                    child: Text(
                      "Sign In",
                      style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700),
                    ),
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

  void _handleSkip() {
    final box = GetStorage();
    box.write(AppConstants.onBoarding, true);

    // MySharedPref.saveBooleanValue(AppConstants.onBoarding, true);
    // Get.offAll(()=>BottomNavScreen());
    Get.to(() => QuesAnsPage());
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

  const _OnboardingData({required this.title, required this.description, required this.assetPath, required this.circleColor});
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
          Image.asset(data.assetPath, height: Get.height * 0.3),
          const SizedBox(height: 16),

          // Title
          Text(
            data.title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.primary),
          ),

          const SizedBox(height: 12),

          // Description
          Text(
            data.description,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 15, height: 1.4, color: Color(0xFF6E6E6E)),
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
      decoration: BoxDecoration(shape: BoxShape.circle, color: active ? const Color(0xFF6C3DF4) : const Color(0xFFD0D0D0)),
    );
  }
}
