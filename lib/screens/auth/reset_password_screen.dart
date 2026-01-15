import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:receipt_sync/controllers/login_controller.dart';
import 'package:receipt_sync/utils/global.dart';
import 'package:receipt_sync/utils/my_snackbars.dart';
import '../../services/auth_service.dart';
import '../../utils/screen_tracker.dart';



class ResetPasswordScreen extends StatefulWidget {
  final String email;
  final String otp;
  const ResetPasswordScreen({super.key, required this.email, required this.otp});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final AuthService _authService = AuthService();
  final TextEditingController txtPasswordController = TextEditingController();
  final TextEditingController txtConfirmController = TextEditingController();
  LoginController _loginController = Get.put(LoginController());
  bool _loading = false;
  bool _obscure = true;
  bool _obscure2 = true;

  Future<void> _resetPassword() async {
    final newPass = txtPasswordController.text;
    final confirm = txtConfirmController.text;

    if (newPass.isEmpty || confirm.isEmpty) {
      MySnackBar.warningSnackBar(title: "", message: "Please enter password and confirm");
      return;
    }
    if (newPass != confirm) {
      MySnackBar.warningSnackBar(title: "", message: "Passwords do not match");
      return;
    }
    if (newPass.length < 6) {
      MySnackBar.warningSnackBar(title: "", message: "Password should be at least 6 characters");
      return;
    }

    setState(() => _loading = true);
    try {
      // ASSUMPTION: AuthService has a resetPasswordWithOtp(email, otp, newPassword) method
      // Replace with your actual method name if different.
      // await _authService.resetPasswordWithOtp(widget.email, widget.otp, newPass);

      MySnackBar.successSnackBar(title: "Success", message: "Password has been reset. Please log in.");
      Get.offAllNamed('/login');
    } catch (e) {
      MySnackBar.errorSnackBar(title: "Error", message: e.toString());
    } finally {
      setState(() => _loading = false);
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
    txtPasswordController.dispose();
    txtConfirmController.dispose();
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
        // title: const Text("Set New Password"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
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
                  children: [
                    Center(child: Text('Set new password', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: primaryColor))),
                    const SizedBox(height: 12),
                    const Text(
                      'Set a new password for your account.',
                      style: TextStyle(fontSize: 13, color: Color(0xFF7A7A8A)),
                    ),
                    const SizedBox(height: 20),

                    TextField(
                      controller: txtPasswordController,
                      obscureText: _obscure,
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.lock_outline),
                        hintText: 'New password',
                        enabledBorder: const OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                          borderSide: BorderSide(color: Colors.grey),
                        ),
                        filled: true,
                        fillColor: const Color(0xFFF9F9FB),
                        suffixIcon: IconButton(
                          onPressed: () => setState(() => _obscure = !_obscure),
                          icon: Icon(_obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    TextField(
                      controller: txtConfirmController,
                      obscureText: _obscure2,
                      decoration:  InputDecoration(
                        prefixIcon: Icon(Icons.lock_outline),
                        hintText: 'Confirm new password',
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                          borderSide: BorderSide(color: Colors.grey),
                        ),

                        filled: true,
                        fillColor: Color(0xFFF9F9FB),
                        suffixIcon: IconButton(
                          onPressed: () => setState(() => _obscure2 = !_obscure2),
                          icon: Icon(_obscure2 ? Icons.visibility_off_outlined : Icons.visibility_outlined),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    SizedBox(
                      width: double.infinity,
                      height: 44,
                      child: FilledButton(
                        style: FilledButton.styleFrom(backgroundColor: primaryColor, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100))),
                        onPressed: ()async {
                          final newPass = txtPasswordController.text;
                          final confirm = txtConfirmController.text;

                          if (newPass.isEmpty || confirm.isEmpty) {
                            MySnackBar.warningSnackBar(title: "", message: "Please enter password and confirm");
                            return;
                          }
                          if (newPass != confirm) {
                            MySnackBar.warningSnackBar(title: "", message: "Passwords do not match");
                            return;
                          }
                          if (newPass.length < 6) {
                            MySnackBar.warningSnackBar(title: "", message: "Password should be at least 8 characters");
                            return;
                          }
                          setState(() => _loading = true);
                       await    _loginController.resetPassword(email: widget.email, password: newPass);
                          setState(() => _loading = false);
                        },
                        child: _loading ? const SizedBox(height: 18, width: 18, child: CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation(Colors.white))) : const Text('Save', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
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
