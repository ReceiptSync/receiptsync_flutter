import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:receipt_sync/controllers/login_controller.dart';
import 'package:receipt_sync/screens/auth/reset_password_screen.dart';
import 'package:receipt_sync/utils/global.dart';
import 'package:receipt_sync/utils/my_snackbars.dart';
import '../../services/auth_service.dart';
import '../../utils/screen_tracker.dart';

class OtpVerificationScreen extends StatefulWidget {
  final String email;
  String otp;
  final String from;
  final Map<String, dynamic>? registerData;

  OtpVerificationScreen({super.key, required this.email, required this.otp, required this.from, this.registerData});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final AuthService _authService = AuthService();
  final TextEditingController txtOtpController = TextEditingController();
  LoginController _loginController = Get.put(LoginController());
  bool _loading = false;
  int _resendCooldown = 0; // seconds

  @override
  void initState() {
    ScreenTracker.start(Get.currentRoute);
    super.initState();
    _startResendCooldown();
  }

  void _startResendCooldown() {
    _resendCooldown = 30; // 30 seconds cooldown
    Future.doWhile(() async {
      if (_resendCooldown <= 0) return false;
      await Future.delayed(const Duration(seconds: 1));
      if (!mounted) return false;
      setState(() => _resendCooldown--);
      return _resendCooldown > 0;
    });
  }

  Future<void> _verifyOtp() async {
    final otp = txtOtpController.text.trim();
    if (otp.isEmpty) {
      MySnackBar.warningSnackBar(title: "", message: "Please enter OTP");
      return;
    } else if (otp != widget.otp) {
      MySnackBar.warningSnackBar(title: "", message: "Please enter valid OTP");
      return;
    }

    setState(() => _loading = true);

    try {
      MySnackBar.successSnackBar(title: "Verified", message: "OTP verified");
      if (widget.from == 'signup') {
        await _loginController.registerUser(
          fullName: widget.registerData!['name'],
          email: widget.registerData!['email'],
          password: widget.registerData!['password'],
          context: context,
          showLoader: true,
          from: widget.registerData!['from'],
        );
        return;
      } else {
        Get.off(() => ResetPasswordScreen(email: widget.email, otp: otp));
      }
    } catch (e) {
      MySnackBar.errorSnackBar(title: "Error", message: e.toString());
    } finally {
      setState(() => _loading = false);
    }
  }

  Future<void> _resendOtp() async {
    if (_resendCooldown > 0) return;
    txtOtpController.clear();
    setState(() => _loading = true);
    try {
      // await _authService.sendOtp(widget.email);
      String? otp = await _loginController.sendOtp(email: widget.email, from: widget.from);
      if (otp != null) {
        widget.otp = otp;
      }
      // MySnackBar.successSnackBar(title: "Sent", message: "OTP resent to ${widget.email}");
      _startResendCooldown();
    } catch (e) {
      MySnackBar.errorSnackBar(title: "Error", message: e.toString());
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    ScreenTracker.stop(Get.currentRoute);
    txtOtpController.dispose();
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
        // title: const Text("Verify OTP"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            children: [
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
                        'Enter OTP',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: primaryColor),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text('We sent a 6-digit code to ${widget.email}', style: TextStyle(fontSize: 13, color: Colors.grey.shade700)),
                    const SizedBox(height: 20),

                    // OTP
                    // TextField(
                    //   controller: txtOtpController,
                    //   keyboardType: TextInputType.number,
                    //   decoration: const InputDecoration(
                    //     prefixIcon: Icon(Icons.vpn_key_outlined),
                    //     hintText: 'Enter OTP',
                    //     enabledBorder: OutlineInputBorder(
                    //       borderRadius: BorderRadius.all(Radius.circular(12)),
                    //       borderSide: BorderSide(color: Colors.grey),
                    //     ),
                    //     filled: true,
                    //     fillColor: Color(0xFFF9F9FB),
                    //     contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    //   ),
                    // ),
                    PinCodeTextField(
                      autoDisposeControllers: false,
                      controller: txtOtpController,
                      appContext: context,
                      textStyle: TextStyle(fontSize: 16.0),
                      length: 6,
                      animationType: AnimationType.slide,
                      errorTextDirection: TextDirection.rtl,
                      errorTextSpace: 30,
                      // validator: (v) {
                      //   if (v!.length < 6) {
                      //     return 'Enter valid OTP';
                      //   } else if (v.trim() != widget.otp){
                      //     return 'Enter valid OTP';
                      //   }else{
                      //     return null;
                      //   }
                      // },
                      pinTheme: PinTheme(
                        // borderWidth: 1,
                        shape: PinCodeFieldShape.box,
                        borderRadius: BorderRadius.circular(10),
                        fieldHeight: 50,
                        fieldWidth: 40,
                        activeColor: primaryColor,
                        activeFillColor: Colors.transparent,

                        selectedColor: primaryColor,
                        selectedFillColor: Colors.transparent,

                        inactiveColor: Colors.grey,
                        inactiveFillColor: Colors.transparent,
                      ),
                      cursorColor: primaryColor,
                      animationDuration: const Duration(milliseconds: 300),
                      enableActiveFill: true,
                      keyboardType: TextInputType.number,
                      // errorAnimationController: getXController.errorController,
                      onCompleted: (v) {
                        // getXController.enteredOtp.value = v;
                        if (kDebugMode) log('OtpVerification Value : $v');
                        // if (kDebugMode) log('OtpVerification EnteredOtp : ${getXController.enteredOtp.value}');
                      },
                      onChanged: (value) {
                        if (!mounted) {
                          return;
                        }
                        setState(() {});
                      },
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
                        onPressed: _loading ? null : _verifyOtp,
                        child: _loading
                            ? const SizedBox(
                                height: 18,
                                width: 18,
                                child: CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation(Colors.white)),
                              )
                            : const Text('Verify OTP', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                      ),
                    ),

                    const SizedBox(height: 12),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Didn\'t receive? ', style: TextStyle(color: Colors.grey.shade600)),
                        TextButton(
                          onPressed: (_resendCooldown > 0 || _loading) ? null : _resendOtp,
                          child: Text(_resendCooldown > 0 ? 'Resend in $_resendCooldown s' : 'Resend OTP'),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),

                    Center(
                      child: TextButton(
                        onPressed: () {
                          Get.back(); // back to email screen
                        },
                        style: TextButton.styleFrom(foregroundColor: primaryColor),
                        child: const Text('Change email'),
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
