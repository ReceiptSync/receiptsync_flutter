// -----------------------------------------------------------------------------
// File: screens/auth/forgot_password_screen.dart
// Purpose: Enter email -> send OTP
// -----------------------------------------------------------------------------

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:receipt_sync/controllers/login_controller.dart';
import 'package:receipt_sync/utils/global.dart';
import 'package:receipt_sync/utils/my_snackbars.dart';
import '../../services/auth_service.dart';
import '../../utils/screen_tracker.dart';
import 'otp_screen.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  LoginController _loginController = Get.put(LoginController());
  final TextEditingController txtEmailController = TextEditingController();
  bool _loading = false;

  @override
  void initState() {
    ScreenTracker.start(Get.currentRoute);
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    ScreenTracker.stop(Get.currentRoute);
    txtEmailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const primaryColor = AppColors.primary;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: primaryColor,
        elevation: 0,
        // title: const Text("Forgot Password"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            children: [
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [BoxShadow(blurRadius: 24, offset: const Offset(0, 12), color: Colors.black.withOpacity(0.06))],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Text(
                        'Forgot Password',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: primaryColor),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Enter the email associated with your account and we\'ll send a One Time Password (OTP).',
                      style: TextStyle(fontSize: 13, color: Color(0xFF7A7A8A)),
                    ),
                    const SizedBox(height: 20),

                    // Email
                    TextField(
                      controller: txtEmailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.mail_outline),
                        hintText: 'Email',
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                          borderSide: BorderSide(color: Colors.grey),
                        ),
                        filled: true,
                        fillColor: Color(0xFFF9F9FB),
                        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      ),
                    ),

                    const SizedBox(height: 20),

                    SizedBox(
                      width: double.infinity,
                      height: 44,
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: primaryColor,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                        ),
                        onPressed: () async {
                          final email = txtEmailController.text.trim();
                          if (email.isEmpty) {
                            MySnackBar.warningSnackBar(title: "", message: "Please enter email");
                            return;
                          }
                          var otp = await _loginController.sendOtp(email: email, from: 'forgot');
                          if (otp != null) {
                            Get.to(() => OtpVerificationScreen(email: email, otp: otp, from: 'forgot'));
                          }
                        },
                        child: _loading
                            ? const SizedBox(
                                height: 18,
                                width: 18,
                                child: CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation(Colors.white)),
                              )
                            : const Text('Send OTP', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                      ),
                    ),

                    const SizedBox(height: 12),

                    Center(
                      child: TextButton(
                        onPressed: () {
                          Get.back();
                        },
                        style: TextButton.styleFrom(foregroundColor: primaryColor),
                        child: const Text('Back to Log In'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
