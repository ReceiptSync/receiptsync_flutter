import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:receipt_sync/network/api_constant.dart';
import 'package:receipt_sync/screens/auth/register_screen.dart';
import 'package:receipt_sync/utils/assets.dart';
import 'package:receipt_sync/utils/global.dart';
import 'package:receipt_sync/utils/my_snackbars.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../controllers/login_controller.dart';
import '../../services/auth_service.dart';
import '../../utils/screen_tracker.dart';
import 'forgot_password_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, this.from = "login"});
  final String from;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final AuthService _authService = AuthService();
  TextEditingController txtEmailController = TextEditingController();
  TextEditingController txtPasswordController = TextEditingController();
  bool _loading = false;
  String? _error;
  bool _obscurePassword = true;

  // You can also add TextEditingControllers here if needed.
  // top of _LoginScreenState
  final LoginController _loginController = Get.put(LoginController());

  // replace _handleGoogle() body with:
  Future<void> _handleGoogle() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      // You still call your AuthService to sign-in with Google to get Firebase user info
      final userCredential = await _authService.signInWithGoogle(context);
      final email = userCredential?.user?.email;
      final name = userCredential?.user?.displayName ?? '';

      if (email != null) {
        await _loginController.loginWithSocial(provider: 'GOOGLE', email: email, fullName: name, context: context, showLoader: true, from: widget.from);
      }
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      setState(() => _loading = false);
    }
  }

  // replace _handleApple similarly:
  Future<void> _handleApple() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final userCredential = await _authService.signInWithApple(context);
      final email = userCredential?['email'];
      final name = userCredential?["name"] ?? '';

      if (email != null) {
        await _loginController.loginWithSocial(provider: 'APPLE', email: email, fullName: name, context: context, showLoader: true, from: widget.from);
      }
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      setState(() => _loading = false);
    }
  }

  handleStaticLogin() async {
    if (txtEmailController.text.trim().isEmpty) {
      MySnackBar.warningSnackBar(title: "", message: "Please enter email");
    } else if (txtPasswordController.text.trim().isEmpty) {
      MySnackBar.warningSnackBar(title: "", message: "Please enter password");
    } else {
      await _loginController.loginWithEmail(email: txtEmailController.text.trim(), password: txtPasswordController.text, context: context, showLoader: true, from: widget.from);
      // if (widget.from == "scan") {
      //   Get.to(() => ConnectGoogleAccountScreen(from: widget.from));
      // } else {
      //   Get.offAll(() => ConnectGoogleAccountScreen());
      // }
    }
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
    const primaryColor = AppColors.primary; // Purple
    // if (kDebugMode) log(MediaQuery.of(context).viewInsets.bottom.toString());
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [BoxShadow(blurRadius: 8, spreadRadius: 0, offset: const Offset(0, 4), color: Colors.black.withOpacity(0.06))],
                      ),
                      child: Icon(Icons.receipt_long, size: 24, color: primaryColor),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'ReceiptSync',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: primaryColor),
                    ),
                  ],
                ),

                const SizedBox(height: 32),

                // Card container
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [BoxShadow(blurRadius: 24, spreadRadius: 0, offset: const Offset(0, 12), color: Colors.black.withOpacity(0.06))],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Text(
                          'Welcome Back',
                          style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700, color: AppColors.primary),
                        ),
                      ),
                      const SizedBox(height: 24),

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
                      const SizedBox(height: 16),

                      // Password
                      TextField(
                        controller: txtPasswordController,
                        obscureText: _obscurePassword,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.lock_outline),
                          hintText: 'Password',
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                            borderSide: BorderSide(color: Colors.grey),
                          ),
                          filled: true,
                          fillColor: const Color(0xFFF9F9FB),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                            icon: Icon(_obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Log In button
                      SizedBox(
                        width: double.infinity,
                        height: 40,
                        child: FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: primaryColor,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                          ),
                          onPressed: () {
                            handleStaticLogin();
                          },
                          child: const Text('Log In', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Forgot password
                      Center(
                        child: TextButton(
                          onPressed: () async {
                            Get.to(()=> ForgotPasswordScreen());
                          },
                          style: TextButton.styleFrom(foregroundColor: primaryColor),
                          child: const Text('Forgot Password?', style: TextStyle(decoration: TextDecoration.underline)),
                        ),
                      ),

                      const SizedBox(height: 8),

                      // Divider with "or"
                      Row(
                        children: [
                          const Expanded(child: Divider(thickness: 1, height: 1)),
                          const SizedBox(width: 8),
                          Text('or', style: TextStyle(color: Colors.grey.shade600)),
                          const SizedBox(width: 8),
                          const Expanded(child: Divider(thickness: 1, height: 1)),
                        ],
                      ),

                      const SizedBox(height: 16),

                      // Google button
                      SizedBox(
                        width: double.infinity,
                        height: 40,
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: Colors.grey.shade300),
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                            backgroundColor: Colors.white,
                          ),
                          onPressed: () {
                            // _handleGoogle();
                            // _authService.connectGoogleSheets();
                            // Get.offAll(()=>BottomNavScreen());
                            _handleGoogle();
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // Replace with Image.asset for real Google logo
                              Image(image: AssetImage(AppAssets.googleIc), height: 25),
                              const SizedBox(width: 8),
                              const Text(
                                'Continue with Google',
                                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: Colors.black),
                              ),
                            ],
                          ),
                        ),
                      ),
                      if(Platform.isIOS)
                        ...[
                      const SizedBox(height: 12),

                      // Apple button
                      SizedBox(
                        width: double.infinity,
                        height: 40,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                            padding: EdgeInsets.zero,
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
                      )
],
                      const SizedBox(height: 16),

                      // Sign up text
                      Center(
                        child: RichText(
                          text: TextSpan(
                            style: const TextStyle(fontSize: 14, color: Color(0xFF777789)),
                            children: [
                              const TextSpan(text: "Don't have an account? "),
                              WidgetSpan(
                                child: InkWell(
                                  onTap: () {
                                    if (widget.from == 'scan') {
                                      Get.to(() => RegisterScreen(from: widget.from));
                                    } else {
                                      Get.off(() => RegisterScreen(from: widget.from));
                                    }
                                  },
                                  child: Text(
                                    'Sign Up',
                                    style: const TextStyle(fontWeight: FontWeight.w600, color: primaryColor, decoration: TextDecoration.underline),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Terms text
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFF9A9AAF),
                        height: 1.4,
                      ),
                      children: [
                        const TextSpan(text: 'By continuing, you agree to our '),

                        TextSpan(
                          text: 'Terms of Service',
                          style: const TextStyle(
                            decoration: TextDecoration.underline,
                            color: Colors.blue,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () async {
                              final url = Uri.parse(
                                  "https://www.apple.com/legal/internet-services/itunes/dev/stdeula/"
                              );
                                await launchUrl(url, mode: LaunchMode.externalApplication);
                            },
                        ),

                        const TextSpan(text: ' and '),

                        TextSpan(
                          text: 'Privacy Policy',
                          style: const TextStyle(
                            decoration: TextDecoration.underline,
                            color: Colors.blue,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () async {
                              final url = Uri.parse(urlPrivacy);

                                await launchUrl(url, mode: LaunchMode.externalApplication);
                            },
                        ),

                        const TextSpan(text: '.'),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Future<void> scanDocument() async {
  //   //by default way they fetch pdf for android and png for iOS
  //   dynamic scannedDocuments;
  //   try {
  //     scannedDocuments = await FlutterDocScanner().getScanDocuments(page: 3) ??
  //         'Unknown platform documents';
  //   } on PlatformException {
  //     scannedDocuments = 'Failed to get scanned documents.';
  //   }
  //  if(kDebugMode)  print(scannedDocuments.toString());
  // }
}
