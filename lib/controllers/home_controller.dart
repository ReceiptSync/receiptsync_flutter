import 'dart:convert';
import 'dart:developer';

import 'package:currency_picker/currency_picker.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:receipt_sync/utils/my_snackbars.dart';

import '../models/repsonse/login_responseModel.dart';
import '../models/repsonse/scan_receipt_data_responseModel.dart';
import '../network/api_clients.dart';
import '../network/api_constant.dart';
import '../screens/bottomNavBar/history/receipt_details.dart';
import '../utils/constants.dart';
import '../utils/shared_prefs.dart';

class HomeController extends GetxController {
  final ApiClients _api = ApiClients();
  List<ScanData> scannedReceipts = [];
  List<ScanData> homeScreenReceipts = [];
  List<String> categories = [];
  var userData = Rxn<UserModel>();

  Future<ScanDataResponseModel?> extractData(List<String> imagesPath) async {
    int? userId = await MySharedPref.readIntValue(AppConstants.userId);
    var param = {"user_id": userId};

    var images = {"scan_image": imagesPath};

    final res = await _api.requestMultipart(
      url: Uri.parse(urlExtractReceiptData),
      param: param,
      context: Get.context!,
      showLoader: false,
      files: images,
    );

    if (res != null) {
      log(jsonEncode(res));
      ScanDataResponseModel responseModel = ScanDataResponseModel.fromJson(res);
      // if (responseModel.status == 200) {
      //
      // }
      return responseModel;
    }
    return null;
  }

  Future<bool> exportToSheets(ScanData receipt) async {
    int? userId = await MySharedPref.readIntValue(AppConstants.userId);
    String? token = await MySharedPref.readStringValue(AppConstants.accessToken);

    var param = {"user_id": userId, "data": receipt.toJson()};
    final res = await _api.requestPost(
      url: Uri.parse(urlExportToExcel),
      parameters: jsonEncode(param),
      context: Get.context!,
      showLoader: true,
      accessToken: token,
    );

    if (res != null) {
      log(jsonEncode(res));

      if (res['status'] == 200) {
        return true;
      }
    }
    return false;
  }

  Future<bool> saveCurrency(String curr) async {
    int? userId = await MySharedPref.readIntValue(AppConstants.userId);
    String? token = await MySharedPref.readStringValue(AppConstants.accessToken);

    var param = {"user_id": userId, "currency": curr};
    final res = await _api.requestPost(
      url: Uri.parse(urlSaveCurrency),
      parameters: jsonEncode(param),
      context: Get.context!,
      showLoader: false,
      accessToken: token,
    );

    if (res != null) {
      log(jsonEncode(res));

      if (res['status'] == 200) {
        return true;
      }
    }
    return false;
  }

  Future<void> fetchHistory({DateTime? from, DateTime? to, String? category, int page = 1}) async {
    try {
      int? userId = await MySharedPref.readIntValue(AppConstants.userId);
      String? token = await MySharedPref.readStringValue(AppConstants.accessToken);
      final param = {
        'user_id': userId,
        "from_date": from != null ? DateFormat("yyyy-MM-dd").format(from) : null,
        "to_date": to != null ? DateFormat("yyyy-MM-dd").format(to) : null,
        "category": category,
        "page": page,
      };

      final res = await _api.requestPost(
        url: Uri.parse(urlGetReceipts), // replace with actual endpoint constant
        parameters: jsonEncode(param),
        context: Get.context!,
        showLoader: false,
        accessToken: token,
      );

      if (res != null) {
        // expected: { status: 200, data: [ { ...receipt... }, ... ] }
        // adapt parsing if your API shape is different
        final status = res['status'];
        if (status == 200) {
          final data = res['data'];
          if (page == 1) {
            scannedReceipts.clear();
          }
          for (var itemJson in data) {
            try {
              scannedReceipts.add(ScanData.fromJson(itemJson));
            } catch (e) {
              // ignore malformed item but log
              // print('Failed to parse receipt item: $e');
            }
          }

          if (page == 1 && (from == null && to == null && category == null)) {
            homeScreenReceipts = scannedReceipts.length > 5 ? scannedReceipts.sublist(0, 5) : scannedReceipts;
          }
        } else {
          // show message
          MySnackBar.errorSnackBar(title: "Failed", message: res['message']?.toString() ?? 'Failed to load receipts');
        }
      }
    } catch (e) {
    } finally {}
  }

  Future<void> fetchCategories() async {
    try {
      int? userId = await MySharedPref.readIntValue(AppConstants.userId);
      String? token = await MySharedPref.readStringValue(AppConstants.accessToken);
      final param = {'user_id': userId};

      final res = await _api.requestPost(
        url: Uri.parse(urlGetCategories), // replace with actual endpoint constant
        parameters: jsonEncode(param),
        context: Get.context!,
        showLoader: false,
        accessToken: token,
      );

      if (res != null) {
        // expected: { status: 200, data: [ { ...receipt... }, ... ] }
        // adapt parsing if your API shape is different
        final status = res['status'];
        if (status == 200) {
          categories = res["categories"].cast<String>();
          log(categories.toString());
        }
      }
    } catch (e) {
    } finally {}
  }

  Future<void> getProfileData() async {
    try {
      int? userId = await MySharedPref.readIntValue(AppConstants.userId);
      String? token = await MySharedPref.readStringValue(AppConstants.accessToken);
      final param = {'user_id': userId};

      final res = await _api.requestPost(
        url: Uri.parse(urlGetProfile), // replace with actual endpoint constant
        parameters: jsonEncode(param),
        context: Get.context!,
        showLoader: false,
        accessToken: token,
      );
      if (res != null) {
        LoginApiResponseModel responseModel = LoginApiResponseModel.fromJson(res);
        if (responseModel.status == 200) {
          final userModel = responseModel.data!;
          userData.value = userModel;

          // save tokens
          await MySharedPref.saveStringValue(AppConstants.currencySymbol, userModel.currency ?? "USD");
          await MySharedPref.saveStringValue(
            AppConstants.currencySymbol,
            CurrencyService().findByCode(userModel.currency ?? "USD")!.symbol,
          );
          await MySharedPref.saveBooleanValue(AppConstants.isGoogleConnected, userModel.isGoogleConnected!);
          await MySharedPref.saveStringValue(AppConstants.userData, jsonEncode(userModel.toJson()));
        } else {
          MySnackBar.errorSnackBar(title: "Failed", message: responseModel.msg ?? _api.errorMessage);
        }
      }
    } catch (e) {
    } finally {}
  }
}
