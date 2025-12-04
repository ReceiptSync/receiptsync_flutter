// controllers/login_controller.dart

import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:receipt_sync/utils/constants.dart';
import 'package:receipt_sync/utils/my_snackbars.dart';

import '../models/repsonse/login_responseModel.dart';
import '../network/api_clients.dart';
import '../network/api_constant.dart';
import '../utils/shared_prefs.dart';

import '../screens/auth/connect_google_account_page.dart';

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
  }) async {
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
        await MySharedPref.saveIntValue(AppConstants.userId,userModel.id!);
        await MySharedPref.saveStringValue(AppConstants.userData, jsonEncode(userModel.toJson()));

        // Navigate after success
        if (from == "scan") {
          Get.to(() => ConnectGoogleAccountScreen(from: from));
        } else {
          Get.offAll(() => ConnectGoogleAccountScreen());
        }
      } else {
        MySnackBar.errorSnackBar(title: "Failed", message: responseModel.msg ??  _api.errorMessage);
      }
    } catch (e) {

    } finally {

    }
  }


  /// ------------------ REGISTER (MANUAL) ------------------
  Future<void> registerUser({
    required String fullName,
    required String email,
    required String password,
    required BuildContext context,
    bool showLoader = true,
    String from = "login",
  }) async {

    final body = jsonEncode({
      "full_name": fullName,
      "email": email,
      "password": password,
    });

    try {
      final res = await _api.requestPost(
        url: Uri.parse(urlRegister),
        parameters: body,
        context: context,
        showLoader: showLoader,
      );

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
        await MySharedPref.saveIntValue(AppConstants.userId,userModel.id!);
        await MySharedPref.saveStringValue(AppConstants.userData, jsonEncode(userModel.toJson()));

        // Navigate after success
        if (from == "scan") {
          Get.to(() => ConnectGoogleAccountScreen(from: from));
        } else {
          Get.offAll(() => ConnectGoogleAccountScreen());
        }
      } else {
        MySnackBar.errorSnackBar(title: "Failed", message: responseModel.msg ??  _api.errorMessage);
      }
    } catch (e) {

    } finally {

    }
  }



  /// ------------------ SOCIAL LOGIN ------------------
  Future<void> loginWithSocial({
    required String provider,
    required String email,
    String? fullName,
    required BuildContext context,
    bool showLoader = true,
    String from = "login",
  }) async {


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
        await MySharedPref.saveIntValue(AppConstants.userId,userModel.id!);
        await MySharedPref.saveStringValue(AppConstants.userData, jsonEncode(userModel.toJson()));

        // Navigate after success
        if (from == "scan") {
          Get.to(() => ConnectGoogleAccountScreen(from: from));
        } else {
          Get.offAll(() => ConnectGoogleAccountScreen());
        }
      } else {
        MySnackBar.errorSnackBar(title: "Failed", message: responseModel.msg ?? _api.errorMessage);
      }
    } catch (e) {

    } finally {

    }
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
