// controllers/login_controller.dart

import 'dart:convert';
import 'dart:developer';

import 'package:currency_picker/currency_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:receipt_sync/utils/constants.dart';
import 'package:receipt_sync/utils/global.dart';
import 'package:receipt_sync/utils/my_snackbars.dart';

import '../models/repsonse/login_responseModel.dart';
import '../network/api_clients.dart';
import '../network/api_constant.dart';
import '../screens/auth/connect_google_account_page.dart';
import '../screens/auth/try_for_screen.dart';
import '../screens/bottomNavBar/bottom_nav_screen.dart';
import '../screens/onboarding_screens/after_reg_pop_screen.dart';
import '../utils/shared_prefs.dart';

class LoginController extends GetxController {
  final ApiClients _api = ApiClients();

  var user = Rxn<UserModel>();

  /// ------------------ EMAIL LOGIN ------------------
  Future<void> loginWithEmail({
    required String email,
    required String password,
    required BuildContext context,
    bool showLoader = true,
    String from = "login",
  }) async
  {
    final payload = jsonEncode({"email": email, "password": password});

    try {
      final res = await _api.requestPost(url: Uri.parse(urlLogin), parameters: payload, context: context, showLoader: showLoader);
      if (res == null) {
        MySnackBar.errorSnackBar(title: "Failed", message: "");
        return;
      }
      LoginApiResponseModel responseModel = LoginApiResponseModel.fromJson(res);
      if (responseModel.status == 200) {
        final userModel = responseModel.data!;
        user.value = userModel;

        // save tokens
        await MySharedPref.saveStringValue(AppConstants.accessToken, userModel.apiToken!.access ?? "");
        await MySharedPref.saveStringValue(AppConstants.refreshToken, userModel.apiToken!.refresh ?? "");

        // Save user model
        await MySharedPref.saveIntValue(AppConstants.userId, userModel.id!);
        await MySharedPref.saveBooleanValue(AppConstants.isGoogleConnected, userModel.isGoogleConnected!);
        await MySharedPref.saveStringValue(AppConstants.currencySymbol, userModel.currency ?? "USD");
        await MySharedPref.saveStringValue(AppConstants.currencySymbol, CurrencyService().findByCode(userModel.currency ?? "USD")!.symbol);
        await MySharedPref.saveStringValue(AppConstants.userData, jsonEncode(userModel.toJson()));

        // Navigate after success

        // bool oneDayFreeTrialUsed = false;
        // if (!oneDayFreeTrialUsed) {
        //   Get.off(() => TryForScreen());
        //   //   Get.off(() => TrialTimelinePage());
        //   return;
        // }
        if (user.value!.isGoogleConnected!) {
          Get.offAll(() => BottomNavScreen());
        } else {
          if (from == "scan") {
            Get.to(() => ConnectGoogleAccountScreen(from: from));
          } else {
            Get.offAll(() => ConnectGoogleAccountScreen());
          }
        }
      } else {
        MySnackBar.errorSnackBar(title: "Failed", message: responseModel.msg ?? _api.errorMessage);
      }
    } catch (e) {
    } finally {}
  }

  /// ------------------ REGISTER (MANUAL) ------------------
  Future<void> registerUser({
    required String fullName,
    required String email,
    required String password,
    required BuildContext context,
    bool showLoader = true,
    String from = "login",
  }) async
  {
    final body = jsonEncode({"full_name": fullName, "email": email, "password": password});

    try {
      final res = await _api.requestPost(url: Uri.parse(urlRegister), parameters: body, context: context, showLoader: showLoader);

      if (res == null || res["data"] == null) {
        return;
      }

      LoginApiResponseModel responseModel = LoginApiResponseModel.fromJson(res);
      if (responseModel.status == 200) {
        final userModel = responseModel.data!;
        user.value = userModel;

        // save tokens

        await MySharedPref.saveStringValue(AppConstants.accessToken, userModel.apiToken!.access ?? "");
        await MySharedPref.saveStringValue(AppConstants.refreshToken, userModel.apiToken!.refresh ?? "");

        // Save user model
        await MySharedPref.saveIntValue(AppConstants.userId, userModel.id!);
        await MySharedPref.saveStringValue(AppConstants.currencySymbol, userModel.currency ?? "USD");
        await MySharedPref.saveStringValue(AppConstants.currencySymbol, CurrencyService().findByCode(userModel.currency ?? "USD")!.symbol);
        await MySharedPref.saveBooleanValue(AppConstants.isGoogleConnected, userModel.isGoogleConnected!);
        await MySharedPref.saveStringValue(AppConstants.userData, jsonEncode(userModel.toJson()));

        // await submitQuesAns(context: context);

        // Navigate after success

        bool oneDayFreeTrialUsed = false;
        if (!oneDayFreeTrialUsed) {
          Get.off(() => SocialProofScreen());
          //   Get.off(() => TrialTimelinePage());
          return;
        }
        if (from == "scan") {
          Get.to(() => ConnectGoogleAccountScreen(from: from));
        } else {
          Get.offAll(() => ConnectGoogleAccountScreen());
        }
      } else {
        MySnackBar.errorSnackBar(title: "Failed", message: responseModel.msg ?? _api.errorMessage);
      }
    } catch (e) {
    } finally {}
  }

  /// ------------------ QUES (MANUAL) ------------------
  Future<void> submitQuesAns({required BuildContext context, bool showLoader = true}) async {
    final box = GetStorage();
    try {
      int? userId = await MySharedPref.readIntValue(AppConstants.userId);
      String? token = await MySharedPref.readStringValue(AppConstants.accessToken);
      if (token == null) {
        return;
      }
      List<Map<String, dynamic>> _bodyList = [];
      List<Map<String, dynamic>> quesAnsList = [];
      try {
        quesAnsList = await box.read(AppConstants.quesAns);
        if (quesAnsList.isNotEmpty) {
          quesAnsList.forEach((e) {
            final List answers = List.from(e["answers"]); // copy to avoid side effects

            if (answers.isNotEmpty) {
              answers[0] = removeEmojis(answers[0].toString());
            }

            if(kDebugMode)
           if(kDebugMode)  print(jsonEncode(answers));
          });

          _bodyList.addAll(quesAnsList);
          // return;
        }
      } catch (e) {
        // TODO
       if(kDebugMode)  print("Q n ans >>>>>>>>>>> ");
        Get.offAll(() => TryForScreen());
        return;
      }
      _bodyList.removeRange(0, 2);
      // _bodyList.removeLast();
      final body = jsonEncode({
        "user_id": userId,
        "gender": quesAnsList.first["answers"].first,
        "age": quesAnsList[1]["answers"].first,
        "data": _bodyList,
      });
      final res = await _api.requestPost(
        url: Uri.parse(urlSaveQuesAns),
        accessToken: token,
        parameters: body,
        context: context,
        showLoader: showLoader,
      );

      if (res == null) {
        return;
      }

      if (kDebugMode) log(res.toString());

      // LoginApiResponseModel responseModel = LoginApiResponseModel.fromJson(res);
      if (res["status"] == 200) {
       if(kDebugMode)  print("Q n ans >>>>>>>>>>> ");
        Get.offAll(() => TryForScreen());
        return;
      } else {
        MySnackBar.errorSnackBar(title: "Failed", message: res["msg"] ?? _api.errorMessage);
        return;
      }
    } catch (e) {
     if(kDebugMode)  print(e);
    } finally {}
  }

  /// ------------------ SOCIAL LOGIN ------------------
  Future<void> loginWithSocial({
    required String provider,
    required String email,
    String? fullName,
    required BuildContext context,
    bool showLoader = true,
    String from = "login",
  }) async
  {
    final payload = jsonEncode({"email": email, "login_type": provider.toUpperCase(), if (fullName != null) "full_name": fullName});

    try {
      final res = await _api.requestPost(url: Uri.parse(urlSocialLogin), parameters: payload, context: context, showLoader: showLoader);

      if (res == null) {
        return;
      }

      LoginApiResponseModel responseModel = LoginApiResponseModel.fromJson(res);
      if (responseModel.status == 200) {
        final userModel = responseModel.data!;
        user.value = userModel;

        // save tokens

        await MySharedPref.saveStringValue(AppConstants.accessToken, userModel.apiToken!.access ?? "");
        await MySharedPref.saveStringValue(AppConstants.refreshToken, userModel.apiToken!.refresh ?? "");

        // Save user model
        await MySharedPref.saveIntValue(AppConstants.userId, userModel.id!);
        await MySharedPref.saveStringValue(AppConstants.currencySymbol, userModel.currency ?? "USD");
        await MySharedPref.saveStringValue(AppConstants.currencySymbol, CurrencyService().findByCode(userModel.currency ?? "USD")!.symbol);
        await MySharedPref.saveBooleanValue(AppConstants.isGoogleConnected, userModel.isGoogleConnected!);
        await MySharedPref.saveStringValue(AppConstants.userData, jsonEncode(userModel.toJson()));

        // await submitQuesAns(context: context);

        // Navigate after success

        // bool oneDayFreeTrialUsed = false;
        if (responseModel.msg.toString().contains("SignUp")) {
          Get.offAll(() => SocialProofScreen());
        } else if (user.value!.isGoogleConnected!) {
          Get.offAll(() => BottomNavScreen());
        } else {
          if (from == "scan") {
            Get.to(() => ConnectGoogleAccountScreen(from: from));
          } else {
            Get.offAll(() => ConnectGoogleAccountScreen());
          }
        }
      } else {
        MySnackBar.errorSnackBar(title: "Failed", message: responseModel.msg ?? _api.errorMessage);
      }
    } catch (e) {
    } finally {}
  }

  /// ------------------ CONNECT GOOGLE ACCOUNT------------------
  Future<void> connectGoogleAccount({required String authCode, required String from}) async {
    int? userId = await MySharedPref.readIntValue(AppConstants.userId);
    String? token = await MySharedPref.readStringValue(AppConstants.accessToken);
    final payload = jsonEncode({"user_id": userId, "auth_token": authCode});

    try {
      final res = await _api.requestPost(
        url: Uri.parse(urlConnectGoogleAccount),
        parameters: payload,
        context: Get.context,
        showLoader: true,
        accessToken: token,
      );

      if (res == null) {
        return;
      }
      // Print the entire response in console
      debugPrint("Google Connect API Response: ${jsonEncode(res)}");
      // LoginApiResponseModel responseModel = LoginApiResponseModel.fromJson(res);
      if (res['status'] == 200) {
        if (res['is_google_connected']) {
          String? u = await MySharedPref.readStringValue(AppConstants.userData);
          if (u != null) {
            final userModel = UserModel.fromJson(jsonDecode(u));
            userModel.isGoogleConnected = true;
            user.value = userModel;

            // Save user model
            await MySharedPref.saveBooleanValue(AppConstants.isGoogleConnected, userModel.isGoogleConnected!);
            await MySharedPref.saveStringValue(AppConstants.userData, jsonEncode(userModel.toJson()));

            // Navigate after success
            if (from == "scan") {
              Get.until(
                (route) => route.settings.name == "/ReceiptDetail" || route.settings.name == "/ReceiptSavedScreen" || route.isFirst,
              );
            } else if (from == "reconnect") {
              Get.back();
              MySnackBar.successSnackBar(title: "Success", message: res['msg']);
            } else {
              Get.offAll(() => BottomNavScreen());
              MySnackBar.successSnackBar(title: "Success", message: res['msg']);
            }
          }
        }
      } else {
        MySnackBar.errorSnackBar(title: "Failed", message: res['msg'] ?? _api.errorMessage);
      }
    } catch (e) {
    } finally {}
  }

  Future<String?> sendOtp({required String email, required String from}) async {
    int? userId = await MySharedPref.readIntValue(AppConstants.userId);
    String? token = await MySharedPref.readStringValue(AppConstants.accessToken);
    final payload = jsonEncode({"email": email, "request_type": from});
    try {
      final res = await _api.requestPost(
        url: Uri.parse(urlSendOtp),
        parameters: payload,
        context: Get.context,
        showLoader: true,
        accessToken: token,
      );

      if (res == null) {
        return null;
      }
      if (res['status'] == 200) {
        showToast("OTP sent");
        // MySnackBar.successSnackBar(title: "OTP sent", message: "OTP sent to $email");
        debugPrint("OTP received from API: ${res['otp']}");
        return res['otp'];
      } else {
        MySnackBar.errorSnackBar(title: "Failed", message: res['msg'] ?? "Failed to send OTP");
      }
    } catch (e) {
    } finally {}
    return null;
  }

  Future<void> resetPassword({required String email, required String password}) async {
    String? token = await MySharedPref.readStringValue(AppConstants.accessToken);
    final payload = jsonEncode({"email": email, "password": password});
    try {
      final res = await _api.requestPost(url: Uri.parse(urlForgotPassword), parameters: payload, context: Get.context, showLoader: true);

      if (res == null) {
        return;
      }
      if (res['status'] == 200) {
        // MySnackBar.successSnackBar(title: "OTP sent", message: "OTP sent to $email");
        Get.back();
        Get.back();
        MySnackBar.successSnackBar(title: "Success", message: res['msg'] ?? "Password reset successful");
      } else {
        MySnackBar.errorSnackBar(title: "Failed", message: res['msg'] ?? "Failed to send OTP");
      }
    } catch (e) {
    } finally {}
    return;
  }

  /// ------------------ LOAD SAVED SESSION ------------------
  // Future<void> loadFromPrefs() async {
  //   final t = await MySharedPref.readStringValue(AppConstants.accessToken);
  //   final u = await MySharedPref.readStringValue(AppConstants.userData);
  //
  //   if (t != null) token.value = t;
  //
  //   if (u != null) {
  //     final jsonData = jsonDecode(u);
  //     user.value = UserModel.fromJson(jsonData);
  //   }
  // }

  /// ------------------ LOGOUT ------------------
  Future<void> logout() async {
    await MySharedPref.clearPreference();
    user.value = null;
    Get.offAll(() => ConnectGoogleAccountScreen());
  }
}
