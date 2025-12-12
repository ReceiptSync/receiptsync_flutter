import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:receipt_sync/screens/onboarding_screens/trial_promo_page.dart';
import 'package:receipt_sync/utils/assets.dart';
import 'package:receipt_sync/utils/global.dart';

import '../bottomNavBar/bottom_nav_screen.dart';


class TrialTimelinePage extends StatelessWidget {
  const TrialTimelinePage({super.key});

  Widget stepItem({
    required IconData icon,
    required String title,
    required String subtitle,
    bool isLast = false,
  }) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left column: icon circle + connector
          Column(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: Colors.deepPurple.shade50,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: Colors.deepPurple, size: 22),
              ),
              if (!isLast)
                Container(
                  width: 2,
                  height: 40,
                  margin: const EdgeInsets.only(top: 6),
                  color: Colors.deepPurple.shade100,
                ),
            ],
          ),

          const SizedBox(width: 16),

          // Right column: texts
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.black87)),
                const SizedBox(height: 6),
                Text(subtitle, style: const TextStyle(fontSize: 14, color: Colors.black54)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Use SafeArea for nice top spacing on phones with notches
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [

            Container(
              color: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // BackButton(),
                  SizedBox(),
                  IconButton(onPressed: (){

                    Get.to(() =>  TrialPromoPage());

                  }, icon: Icon(Icons.clear))
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal:15, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [

                    Image.asset(AppAssets.receipt1Img,height: Get.height*0.2),

                    const SizedBox(height: 18),

                    // Title
                    const Text(
                      'How your ReceiptSync\nfree trial works',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87),
                    ),

                    const SizedBox(height: 15),

                    // Timeline card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
                      // decoration: BoxDecoration(
                      //   color: Colors.white,
                      //   borderRadius: BorderRadius.circular(16),
                      //   boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 12, offset: const Offset(0, 6))],
                      // ),
                      child: Column(
                        children: [
                          stepItem(
                            icon: Icons.card_giftcard,
                            title: 'Today',
                            subtitle: 'Get unlimited access to all ReceiptSync features',
                          ),
                          const SizedBox(height: 6),
                          stepItem(
                            icon: Icons.notifications,
                            title: 'In 6 days',
                            subtitle: 'Get a reminder your trial is about to end',
                          ),
                          const SizedBox(height: 6),
                          stepItem(
                            icon: Icons.credit_card,
                            title: 'In 7 days',
                            subtitle:
                            "You'll be charged \$9.99/month on [date]. Cancel anytime before to avoid charges.",
                            isLast: true,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 10),

                    // Continue CTA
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
                        },
                        child: const Text('Continue', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
