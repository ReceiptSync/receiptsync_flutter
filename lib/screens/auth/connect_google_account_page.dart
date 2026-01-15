import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:receipt_sync/controllers/login_controller.dart';
import 'package:receipt_sync/services/auth_service.dart';
import 'package:receipt_sync/utils/assets.dart';
import 'package:receipt_sync/utils/constants.dart';
import 'package:receipt_sync/utils/global.dart';

import '../bottomNavBar/bottom_nav_screen.dart';
import '../bottomNavBar/settings/subscriptions.dart';

class ConnectGoogleAccountScreen extends StatelessWidget {
  ConnectGoogleAccountScreen({Key? key, this.from = "login"}) : super(key: key);
  final String from;

  final LoginController _loginController = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(elevation: 0,
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 10.0),
          child: OutlinedButton(
            style: OutlinedButton.styleFrom(
              padding: EdgeInsets.symmetric(horizontal: 15),
              visualDensity: VisualDensity.compact
            ),
            onPressed: () {
              Get.offAll((BottomNavScreen()));
            },
            child: const Text(
              "Skip",
              style: TextStyle(color: AppColors.primary,fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ),
        ),
      ],),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Main content centered
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Google logo
                    Image.asset(
                      AppAssets.googleIc, // <-- replace with your asset
                      width: 150,
                      height: 150,
                    ),
                    const SizedBox(height: 0),

                    // Title
                    const Text(
                      'Connect Your Google Account',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.primary),
                    ),
                    const SizedBox(height: 12),

                    // Description
                    const Text(
                      'We need access to Google Sheets to save your receipts. '
                      'Your data stays private and secure.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 15, height: 1.4, color: Color(0xFF6E6E6E)),
                    ),

                    const SizedBox(height: 100),

                    // Continue with Google button
                    _GoogleButton(
                      onPressed: () async {
                        String? authCode = await AuthService.instance.connectGoogleSheets();

                        if (authCode != null) {
                          _loginController.connectGoogleAccount(authCode: authCode, from: from);
                        }
                        // Get.to(()=> SubcriptionsScreen(from: from));
                      },
                    ),
                  ],
                ),
              ),

              // Bottom note
              const SizedBox(height: 16),
              const Center(
                child: Text(
                  'We only access Google Sheets. No other data.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: Color(0xFF9E9E9E)),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}

class _GoogleButton extends StatelessWidget {
  final VoidCallback onPressed;

  const _GoogleButton({Key? key, required this.onPressed}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 6,
      borderRadius: BorderRadius.circular(30),
      shadowColor: Colors.black26,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(30),
        child: Container(
          height: 54,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                AppAssets.googleIc, // small G icon asset
                width: 22,
                height: 22,
              ),
              const SizedBox(width: 12),
              const Text(
                'Continue with Google',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.primary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
