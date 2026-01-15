import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:receipt_sync/controllers/login_controller.dart';
import 'package:receipt_sync/services/auth_service.dart';

import '../../utils/assets.dart';
import '../../utils/global.dart';
import '../../utils/screen_tracker.dart';
import 'register_screen.dart';

class RegisterViaSocialScreen extends StatefulWidget {
  final String from;

  const RegisterViaSocialScreen({Key? key, this.from = "login"}) : super(key: key);

  @override
  State<RegisterViaSocialScreen> createState() => _RegisterViaSocialScreenState();
}

class _RegisterViaSocialScreenState extends State<RegisterViaSocialScreen> {
  bool agreeToTerms = true;
  AuthService _authService = AuthService.instance;
  LoginController _loginController = Get.put(LoginController());

  // replace _handleGoogle() body with:
  Future<void> _handleGoogle() async {
    try {
      // You still call your AuthService to sign-in with Google to get Firebase user info
      final userCredential = await _authService.signInWithGoogle(context);
      final email = userCredential?.user?.email;
      final name = userCredential?.user?.displayName ?? '';

      if (email != null) {
        await _loginController.loginWithSocial(
          provider: 'GOOGLE',
          email: email,
          fullName: name,
          context: context,
          showLoader: true,
          from: widget.from,
        );
      }
    } catch (e) {
    } finally {}
  }

  // replace _handleApple similarly:
  Future<void> _handleApple() async {
    try {
      final userCredential = await _authService.signInWithApple(context);
      final email = userCredential?['email'];
      final name = userCredential?["name"] ?? '';

      if (email != null) {
        await _loginController.loginWithSocial(
          provider: 'APPLE',
          email: email,
          fullName: name,
          context: context,
          showLoader: true,
          from: widget.from,
        );
      }
    } catch (e) {
    } finally {}
  }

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
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
      },
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // const SizedBox(height: 16),
                Center(child: Image.asset("assets/images/_reg_with_social.png", width: Get.width)),
                // const SizedBox(height: 16),
                Text(
                  'Save Your Progress',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primary),
                ),
                Text(
                  'Create an account to sync your data across devices and never lose your progress.',
                  textAlign: TextAlign.start,
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.grey),
                ),
                const SizedBox(height: 32),

                const SizedBox(height: 24),

                // Google button
                SizedBox(
                  width: double.infinity,
                  // height: 40,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: Colors.grey.shade300),
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                      backgroundColor: Colors.white,
                    ),
                    onPressed: () {
                      _handleGoogle();
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Replace with Image.asset for real Google logo
                        Image(image: AssetImage(AppAssets.googleIc), height: 25),
                        const SizedBox(width: 8),
                        const Text('Continue with Google', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ),
                ),
                if (Platform.isIOS) ...[
                  const SizedBox(height: 12),

                  // Apple button
                  SizedBox(
                    width: double.infinity,
                    // height: 40,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        padding: EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                      ),
                      onPressed: () {
                        _handleApple();
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Image(image: AssetImage(AppAssets.appleIc), height: 25, color: Colors.white),
                          SizedBox(width: 8),
                          Text(
                            'Continue with Apple',
                            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],

                const SizedBox(height: 32),

                // const SizedBox(height: 24),

                // Divider with "or"
                Row(
                  children: [
                    const Expanded(child: Divider()),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Text('or', style: const TextStyle(fontSize: 14)),
                    ),
                    const Expanded(child: Divider()),
                  ],
                ),

                const SizedBox(height: 24),

                // Create Account button
                SizedBox(
                  width: double.infinity,
                  // height: 40,
                  child: ElevatedButton(
                    onPressed: () => Get.to(() => RegisterScreen(from: "login")),
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                      padding: EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: AppColors.primary,
                    ),
                    child: const Text(
                      'Use Email Instead',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, fontFamily: myFontFamily, color: Colors.white),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Terms and conditions
                // Row(
                //   crossAxisAlignment: CrossAxisAlignment.center,
                //   children: [
                //     SizedBox(
                //       height: 24,
                //       width: 24,
                //       child: Checkbox(
                //         value: agreeToTerms,
                //         onChanged: (value) {
                //           setState(() => agreeToTerms = value ?? false);
                //         },
                //         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                //       ),
                //     ),
                //     const SizedBox(width: 8),
                //     Expanded(
                //       child: Text.rich(
                //         TextSpan(
                //           text: 'I agree to ',
                //           style: const TextStyle(fontSize: 12),
                //           children: [
                //             TextSpan(
                //               text: 'Terms of Service',
                //               style: const TextStyle(fontSize: 12, decoration: TextDecoration.underline, decorationColor: AppColors.primary, fontWeight: FontWeight.w600, color: AppColors.primary),
                //             ),
                //             const TextSpan(text: ' and ', style: const TextStyle(fontSize: 12)),
                //             TextSpan(
                //               text: 'Privacy Policy',
                //               style: const TextStyle(fontSize: 12, decoration: TextDecoration.underline, decorationColor: AppColors.primary, fontWeight: FontWeight.w600, color: AppColors.primary),
                //             ),
                //           ],
                //         ),
                //       ),
                //     ),
                //   ],
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
