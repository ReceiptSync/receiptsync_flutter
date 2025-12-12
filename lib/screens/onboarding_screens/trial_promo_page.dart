import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:receipt_sync/screens/bottomNavBar/bottom_nav_screen.dart';

import '../../utils/assets.dart';
import '../../utils/global.dart';
import '../bottomNavBar/settings/subscriptions.dart';

class TrialPromoPage extends StatelessWidget {
  const TrialPromoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      // pale purple background
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 20),
        child: Card(
          elevation: 12,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(26),
          ),
          child: Container(
            width: double.infinity,
            constraints: const BoxConstraints(maxWidth: 420),
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 30),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Illustration placeholder (replace with asset/SVG if you have one)
                Image.asset(AppAssets.receipt2Img,height: Get.height*0.2),

                const SizedBox(height: 22),

                // Title
                const Text(
                  '24 hours, on me 👋',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF2C0A5A),
                  ),
                ),

                const SizedBox(height: 12),

                // Body paragraphs
                const Text(
                  "I'd love for you to try the app. Here's a 24-hour trial on me. Nothing you need to do, it's already activated.\n\n"
                      "I wish I could offer a free plan or make this longer, but for transparency I'm using expensive AI providers to power ReceiptSync and simply can't afford to do it.\n\n"
                      "No credit card required. Just enjoy!",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14.5,
                    height: 1.5,
                    color: Color(0xFF4B3A5D),
                  ),
                ),

                const SizedBox(height: 22),

                // CTA button
                SizedBox(
                  width: double.infinity,
                  height: 40,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                    ),
                    onPressed: () {
                      Get.offAll(()=> BottomNavScreen());
                      // Get.offAll(()=> SubcriptionsScreen());
                    },
                    child: const Text('Sounds good!', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
