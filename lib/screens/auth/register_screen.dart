import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:receipt_sync/controllers/login_controller.dart';
import 'package:receipt_sync/network/api_constant.dart';
import 'package:receipt_sync/services/auth_service.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../utils/global.dart';
import '../../utils/my_snackbars.dart';
import '../../utils/screen_tracker.dart';
import 'otp_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({Key? key, required this.from}) : super(key: key);
  final String from;

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool agreeToTerms = false;
  AuthService _authService = AuthService.instance;
  LoginController _loginController = Get.put(LoginController());

  TextEditingController txtFullNameCtrl = TextEditingController();
  TextEditingController txtEmailCtrl = TextEditingController();
  TextEditingController txtPasswordCtrl = TextEditingController();
  TextEditingController txtConfirmPasswordCtrl = TextEditingController();

  // replace _handleGoogle() body with:
  Future<void> _handleGoogle() async {
    try {
      // You still call your AuthService to sign-in with Google to get Firebase user info
      final userCredential = await _authService.signInWithGoogle(context);
      final email = userCredential?.user?.email;
      final name = userCredential?.user?.displayName ?? '';

      if (email != null) {
        await _loginController.loginWithSocial(provider: 'GOOGLE', email: email, fullName: name, context: context, showLoader: true, from: widget.from);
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
        await _loginController.loginWithSocial(provider: 'APPLE', email: email, fullName: name, context: context, showLoader: true, from: widget.from);
      }
    } catch (e) {
    } finally {}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 16),
                Text(
                  'Create Account',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold,fontFamily: myFontFamily, color: AppColors.primary),
                ),
                const SizedBox(height: 32),

                // Full Name
                _AppTextField(textEditingController: txtFullNameCtrl, label: 'Full Name', icon: Icons.person_outline),
                const SizedBox(height: 16),

                // Email
                _AppTextField(textEditingController: txtEmailCtrl, label: 'Email', icon: Icons.email_outlined, keyboardType: TextInputType.emailAddress),
                const SizedBox(height: 16),

                // Password
                _AppTextField(textEditingController: txtPasswordCtrl, label: 'Password', icon: Icons.lock_outline, obscureText: true, helperText: 'At least 8 characters'),
                const SizedBox(height: 16),

                // Confirm Password
                _AppTextField(textEditingController: txtConfirmPasswordCtrl, label: 'Confirm Password', icon: Icons.lock_outline, obscureText: true),
                const SizedBox(height: 16),

                // Terms and conditions
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 24,
                      width: 24,
                      child: Checkbox(
                        value: agreeToTerms,
                        onChanged: (value) {
                          setState(() => agreeToTerms = value ?? false);
                        },
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: RichText(
                        text: TextSpan(
                          text: 'I agree to ',
                          style: const TextStyle(fontSize: 12, color: Colors.black),
                          children: [
                            TextSpan(
                              text: 'Terms of Service',
                              style: const TextStyle(
                                fontSize: 12,
                                decoration: TextDecoration.underline,
                                decorationColor: AppColors.primary,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primary,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () async {
                                  final url = Uri.parse(
                                      "https://www.apple.com/legal/internet-services/itunes/dev/stdeula/"
                                  );
                                    await launchUrl(url, mode: LaunchMode.externalApplication);

                                },
                            ),
                            const TextSpan(text: ' and ', style: TextStyle(fontSize: 12)),
                            TextSpan(
                              text: 'Privacy Policy',
                              style: const TextStyle(
                                fontSize: 12,
                                decoration: TextDecoration.underline,
                                decorationColor: AppColors.primary,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primary,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () async {
                                  final url = Uri.parse(urlPrivacy);

                                  if (await canLaunchUrl(url)) {
                                    await launchUrl(url, mode: LaunchMode.externalApplication);
                                  }
                                },
                            ),
                          ],
                        ),
                      ),
                    ),

                  ],
                ),

                const SizedBox(height: 24),

                // Create Account button
                SizedBox(
                  height: 40,
                  child: ElevatedButton(
                    onPressed: () async {
                      if (txtFullNameCtrl.text.trim().isEmpty) {
                        MySnackBar.warningSnackBar(title: "", message: "Please enter your name");
                        return;
                      }
                      if (txtEmailCtrl.text.trim().isEmpty) {
                        MySnackBar.warningSnackBar(title: "", message: "Please enter email");
                        return;
                      }
                      if (txtPasswordCtrl.text.isEmpty) {
                        MySnackBar.warningSnackBar(title: "", message: "Please enter password");
                        return;
                      }
                      if (txtPasswordCtrl.text.length < 8) {
                        MySnackBar.warningSnackBar(title: "", message: "Password must be minimum 8 characters");
                        return;
                      }

                      if (txtPasswordCtrl.text != txtConfirmPasswordCtrl.text) {
                        MySnackBar.warningSnackBar(title: "", message: "Passwords do not match");
                        return;
                      }
                      if (!agreeToTerms) {
                        MySnackBar.warningSnackBar(title: "", message: "Please agree to the Terms and Conditions");
                        return;
                      }
                      var otp = await _loginController.sendOtp(email: txtEmailCtrl.text.trim(), from: 'signup');
                      if (otp != null) {
                        Get.to(
                          () => OtpVerificationScreen(
                            email: txtEmailCtrl.text.trim(),
                            otp: otp,
                            from: 'signup',
                            registerData: {"email": txtEmailCtrl.text.trim(), "name": txtFullNameCtrl.text.trim(), "password": txtPasswordCtrl.text.trim(), "from": widget.from},
                          ),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                      padding: EdgeInsets.zero,
                      backgroundColor: AppColors.primary,
                    ),
                    child: const Text(
                      'Create Account',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600,fontFamily: myFontFamily, color: Colors.white),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Divider with "or"
                // Row(
                //   children: [
                //     const Expanded(child: Divider()),
                //     Padding(
                //       padding: const EdgeInsets.symmetric(horizontal: 8.0),
                //       child: Text('or', style: const TextStyle(fontSize: 14)),
                //     ),
                //     const Expanded(child: Divider()),
                //   ],
                // ),
                //
                // const SizedBox(height: 24),
                //
                // // Google button
                // SizedBox(
                //   width: double.infinity,
                //   height: 40,
                //   child: OutlinedButton(
                //     style: OutlinedButton.styleFrom(
                //       side: BorderSide(color: Colors.grey.shade300),
                //       padding: EdgeInsets.zero,
                //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                //       backgroundColor: Colors.white,
                //     ),
                //     onPressed: () {
                //       _handleGoogle();
                //     },
                //     child: Row(
                //       mainAxisAlignment: MainAxisAlignment.center,
                //       children: [
                //         // Replace with Image.asset for real Google logo
                //         Image(image: AssetImage(AppAssets.googleIc), height: 25),
                //         const SizedBox(width: 8),
                //         const Text('Continue with Google', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
                //       ],
                //     ),
                //   ),
                // ),
                // if(Platform.isIOS)
                //   ...[
                // const SizedBox(height: 12),
                //
                // // Apple button
                // SizedBox(
                //   width: double.infinity,
                //   height: 40,
                //   child: ElevatedButton(
                //     style: ElevatedButton.styleFrom(
                //       backgroundColor: Colors.black,
                //       padding: EdgeInsets.zero,
                //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                //     ),
                //     onPressed: () {
                //       _handleApple();
                //     },
                //     child: Row(
                //       mainAxisAlignment: MainAxisAlignment.center,
                //       children: const [
                //         Image(image: AssetImage(AppAssets.appleIc), height: 25, color: Colors.white),
                //         SizedBox(width: 8),
                //         Text(
                //           'Continue with Apple',
                //           style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: Colors.white),
                //         ),
                //       ],
                //     ),
                //   ),
                // ),
                // ],
                //
                // const SizedBox(height: 32),
                //
                // // Already have account
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.center,
                //   children: [
                //     Text('Already have an account? ', style: const TextStyle(fontSize: 14)),
                //     GestureDetector(
                //       onTap: () {
                //         if (widget.from == 'scan') {
                //           Get.back();
                //         } else {
                //           Get.off(() => LoginScreen());
                //         }
                //       },
                //       child: const Text(
                //         'Log In',
                //         style: const TextStyle(
                //           fontSize: 14,
                //           decoration: TextDecoration.underline,
                //           decorationColor: AppColors.primary,
                //           fontWeight: FontWeight.w600,
                //           color: AppColors.primary,
                //         ),
                //       ),
                //     ),
                //   ],
                // ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AppTextField extends StatefulWidget {
  final TextEditingController textEditingController;
  final String label;
  final IconData icon;
  final bool obscureText;
  final String? helperText;
  final TextInputType? keyboardType;

  const _AppTextField({Key? key, required this.textEditingController, required this.label, required this.icon, this.obscureText = false, this.helperText, this.keyboardType}) : super(key: key);

  @override
  State<_AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<_AppTextField> {
  bool _obscure = true;

  @override
  void initState() {
    ScreenTracker.start(Get.currentRoute);
    super.initState();
    _obscure = widget.obscureText;
  }

  @override
  void dispose() {
    ScreenTracker.stop(Get.currentRoute);
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.textEditingController,
      obscureText: widget.obscureText ? _obscure : false,
      keyboardType: widget.keyboardType,
      decoration: InputDecoration(
        labelText: widget.label,
        labelStyle: const TextStyle(fontSize: 14),
        isDense: true,
        prefixIcon: Icon(widget.icon),

        // 👁 Add visibility toggle only when obscureText = true
        suffixIcon: widget.obscureText
            ? IconButton(
                icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility),
                onPressed: () {
                  setState(() {
                    _obscure = !_obscure;
                  });
                },
              )
            : null,

        helperText: widget.helperText,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(width: 1, color: Colors.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(width: 1.2, color: AppColors.primary),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      ),
    );
  }
}
