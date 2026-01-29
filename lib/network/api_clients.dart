import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../screens/auth/login_screen.dart';
import '../utils/custom_loader.dart';
import '../utils/global.dart';
import '../utils/shared_prefs.dart';

class ApiClients {
  final errorMessage = "Something went wrong";

  Future<Map<String, dynamic>?> requestGet({
    required Uri url,
    String? accessToken,
    context,
    Map<String, String>? header,
    bool showLoader = false,
  }) async {
    return _handleRequest(method: 'GET', url: url, accessToken: accessToken, context: context, headers: header, showLoader: showLoader);
  }

  Future<Map<String, dynamic>?> requestPost({
    required Uri url,
    required String parameters,
    String? accessToken,
    Map<String, String>? header,
    context,
    bool showLoader = false,
  }) async {
    return _handleRequest(
      method: 'POST',
      url: url,
      accessToken: accessToken,
      context: context,
      headers: header,
      showLoader: showLoader,
      body: parameters,
    );
  }

  Future<Map<String, dynamic>?> _handleRequest({
    required String method,
    required Uri url,
    String? accessToken,
    dynamic body,
    Map<String, String>? headers,
    context,
    bool showLoader = false,
  }) async {
    if (showLoader && context != null) LoadingDialog.show(context);

    try {
      bool? connected = await isInternetAvailable();
      if (connected == false) {
        if (showLoader && context != null) LoadingDialog.dismiss(context);
        showToast("Please check your internet connection!");
        return null;
      }

      if (kDebugMode) log("AccessToken >>>>> $accessToken");

      final headers0 = accessToken == null
          ? {"Content-Type": "application/json"}
          : {"Content-Type": "application/json", "Authorization": "Bearer $accessToken"};

      if (kDebugMode) log("API URL: $url");
      if (body != null) if (kDebugMode) log("Request Body: $body");

      late http.Response response;
      if (method == 'GET') {
        response = await http.get(url, headers: headers ?? headers0);
      } else if (method == 'POST') {
        response = await http.post(url, body: body, headers: headers ?? headers0);
      } else if (method == 'PUT') {
        response = await http.put(url, body: body, headers: headers ?? headers0);
      }

      if (showLoader && context != null) LoadingDialog.dismiss(context);
      if (kDebugMode) if (kDebugMode) log("Response: ${jsonEncode(jsonDecode(response.body))}");

      final result = await handleResponse(response);

      if (result != null && result["message"] == "Your session has expired. Please log in again.") {
        showToast(result["message"]);
        // logout user
        await MySharedPref.clearPreference();
        Get.offAll(() => const LoginScreen());
        return result;
      } else if (result != null && result["code"] == "user_not_found") {
        showToast("Your session has expired. Please login again.");
        await MySharedPref.clearPreference();
        Get.offAll(() => const LoginScreen());
      } else if (result != null && result["detail"] == "Not authenticated") {
        showToast("Your session has expired. Please login again.");
        await MySharedPref.clearPreference();
        Get.offAll(() => const LoginScreen());
      } else {
        return result;
      }
    } catch (e) {
      if (showLoader && context != null && e.toString().contains("ClientException")) LoadingDialog.dismiss(context);
      if (kDebugMode) log("Unexpected Error>>>>>>>>>>> $e");

      showToast("Unexpected Error Occurred! Please try again later");
    }

    return null;
  }

  Future<Map<String, dynamic>?> handleResponse(http.Response response) async {
    final encryptedBody = jsonDecode(response.body);
    Map<String, dynamic>? data;
    //   if(encryptedBody.runtimeType == String) {
    //     final decryptedBody = FernetHelper.decrypt(encryptedBody);
    //     if (kDebugMode) if (kDebugMode) log("Decrypted Response Body: $decryptedBody");
    //     data = json.decode(decryptedBody) as Map<String, dynamic>;
    //   }else {
    data = encryptedBody;
    // if (kDebugMode) if (kDebugMode) log("Decrypted Response Body: $data");
    // }

    return data;
  }

  Future<Map<String, dynamic>?> requestMultipart({
    required Uri url,
    required Map<String, dynamic> param,
    required Map<String, dynamic>? files,
    // required String reqBodyFileName,
    // File? file2,
    // String? reqBodyFileName2,
    String? accessToken,
    bool showLoader = false,
    context,
  }) async {
    if (showLoader && context != null) LoadingDialog.show(context);
    if (kDebugMode) log("THIS IS MULTIPART FORM_DATA");
    if (kDebugMode) log("API : $url");
    if (kDebugMode) log("RequestBody : ${json.encode(param)}");
    bool? connected = await isInternetAvailable();
    if (connected == false) {
      if (showLoader && context != null) LoadingDialog.dismiss(context);
      showToast("Please check your internet connection!");
      return null;
    }

   if(kDebugMode)  print("AccessToken >>>>> $accessToken");

    try {
      var headers = accessToken == null
          ? {"Content-Type": "multipart/form-data"}
          : {"Content-Type": "multipart/form-data", "Authorization": "Bearer $accessToken"};

      var request = http.MultipartRequest('POST', url);
      request = jsonToFormData(request, param);

      if (files != null) {
        for (var f in files.entries) {
          if (f.key == "scan_image") {
            List<String> images = List<String>.from(f.value);
            for (var imgPath in images) {
              // String newPath = await makeShortName(imgPath);

              request.files.add(await http.MultipartFile.fromPath(f.key, imgPath));
            }
          } else {
            // String newPath = await makeShortName(f.value);

            request.files.add(await http.MultipartFile.fromPath(f.key, f.value));
          }
        }
      }

      // request.files.forEach((e) => if (kDebugMode) log(e.toString()));
      // if (kDebugMode) log(request.files.toString());

      // if (file2 != null && reqBodyFileName2 != null) {
      //   request.files.add(await http.MultipartFile.fromPath(reqBodyFileName2, file!.path));
      // }

      request.headers.addAll(headers);

      http.StreamedResponse response = await request.send();

      if (showLoader && context != null) LoadingDialog.dismiss(context);

      if (kDebugMode) log("Printing the status >>>>>> ${response.statusCode}");

      if (response.statusCode == 200) {
        // progressDialog.close();
        var responseString = await response.stream.bytesToString();
        final decodedMap = json.decode(responseString);
        if (kDebugMode) log("Response JSON :${jsonEncode(decodedMap)}");
        return decodedMap;
      } else {
        if (kDebugMode) log("Response JSON :${jsonEncode(jsonDecode(await response.stream.bytesToString()))}");
        // progressDialog.close();
        // if (kDebugMode) log("Request API : null");
        return null;
      }
    } catch (exception) {
      // if (showLoader && context != null) LoadingDialog.dismiss(context);
      if (kDebugMode) log("Request API Exception:  ${exception.toString()}");
      // progressDialog.close();

      return null;
    }
  }

  Future<String> makeShortName(String path) async {
    final File oldFile = File(path);
    var name = DateTime.now().millisecondsSinceEpoch;
    // Pick a new name
    String newName = "${name}.jpg";

    // Create new path in same directory
    final String newPath = oldFile.parent.path + "/$newName";

    // Rename (actually move)
    final File newFile = await oldFile.rename(newPath);
    if (kDebugMode) log(path);
    if (kDebugMode) log(newFile.path);
    return newFile.path;
  }

  jsonToFormData(http.MultipartRequest request, Map<String, dynamic> data) {
    for (var key in data.keys) {
      request.fields[key] = data[key].toString();
    }
    return request;
  }
}
