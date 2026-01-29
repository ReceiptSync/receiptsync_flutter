import 'dart:convert';
import 'dart:developer';
import 'package:currency_picker/currency_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:receipt_sync/utils/global.dart';
import 'package:receipt_sync/utils/my_snackbars.dart';
import '../models/repsonse/login_responseModel.dart';
import '../models/repsonse/scan_receipt_data_responseModel.dart';
import '../network/api_clients.dart';
import '../network/api_constant.dart';
import '../screens/bottomNavBar/home/insights.dart';
import '../utils/constants.dart';
import '../utils/shared_prefs.dart';

class HomeController extends GetxController {
  final ApiClients _api = ApiClients();
  List<ScanData> scannedReceipts = [];
  List<ScanData> homeScreenReceipts = [];
  List<String> categories = [];
  var userData = Rxn<UserModel>();

  // Insights page data
  List<CategoryModel> insightsCategories = [];
  List<MonthlyModel> monthlySpendings = [];

  // summary
  int totalReceipts = 0;
  int categoriesCount = 0;
  double totalSpending = 0.0;

  RxBool insightsLoading = true.obs;
  String? insightsError;

  final List<Color> _colorPalette = [
    Colors.orange,
    const Color(0xFF7E57C2),
    const Color(0xFF8BC34A),
    const Color(0xFFFFC928),
    Colors.blue,
    Colors.purple,
    Colors.teal,
    Colors.redAccent,
  ];

  bool historyDataEnd = false;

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
      if (kDebugMode) log(jsonEncode(res));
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
      if (kDebugMode) log(jsonEncode(res));

      if (res['status'] == 200) {
        return true;
      }
    }
    return false;
  }

  Future<bool> saveCurrency(String curr) async {
    int? userId = await MySharedPref.readIntValue(AppConstants.userId);
    String? token = await MySharedPref.readStringValue(AppConstants.accessToken);
    if (token == null) {
      return false;
    }
    var param = {"user_id": userId, "currency": curr};
    final res = await _api.requestPost(
      url: Uri.parse(urlSaveCurrency),
      parameters: jsonEncode(param),
      context: Get.context!,
      showLoader: false,
      accessToken: token,
    );

    if (res != null) {
      if (kDebugMode) log(jsonEncode(res));

      if (res['status'] == 200) {
        return true;
      }
    }
    return false;
  }

  Future<bool> saveNotificationStatus(bool status) async {
    int? userId = await MySharedPref.readIntValue(AppConstants.userId);
    String? token = await MySharedPref.readStringValue(AppConstants.accessToken);
    if (token == null) {
      return false;
    }
    var param = {"user_id": userId, "is_notification": status};
    final res = await _api.requestPost(
      url: Uri.parse(urlSaveNotificationStatus),
      parameters: jsonEncode(param),
      context: Get.context!,
      showLoader: false,
      accessToken: token,
    );

    if (res != null) {
      if (kDebugMode) log(jsonEncode(res));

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
      if (token == null) {
        return;
      }
      final param = {
        'user_id': userId,
        "from_date": from != null ? DateFormat("yyyy-MM-dd").format(from) : null,
        "to_date": to != null ? DateFormat("yyyy-MM-dd").format(to) : null,
        "category": category,
        "page": page,
      };

      final res = await _api.requestPost(
        url: Uri.parse(urlGetReceipts),
        // replace with actual endpoint constant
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
              //if(kDebugMode)  print('Failed to parse receipt item: $e');
            }
          }

          if (page == 1 && (from == null && to == null && category == null)) {
            homeScreenReceipts = scannedReceipts.length > 5 ? scannedReceipts.sublist(0, 5) : scannedReceipts;
          }

          historyDataEnd = !res['has_next'];
        } else {
          // show message
          MySnackBar.errorSnackBar(title: "Failed", message: res['message']?.toString() ?? 'Failed to load receipts');
        }
      }
    } catch (e) {
    } finally {}
  }

  Future<bool> deleteReceiptFun(String receiptId, {bool showLoader = false}) async {
    int? userId = await MySharedPref.readIntValue(AppConstants.userId);
    String? token = await MySharedPref.readStringValue(AppConstants.accessToken);

    scannedReceipts.removeWhere((e) => e.merchantId == receiptId);
    update(scannedReceipts);

    if (token == null) {
      return false;
    }
    var param = {"user_id": userId, "receipt_id": receiptId};
    final res = await _api.requestPost(
      url: Uri.parse(urlDeleteReceipts),
      parameters: jsonEncode(param),
      context: Get.context!,
      showLoader: showLoader,
      accessToken: token,
    );

    if (res != null) {
      if (kDebugMode) log(jsonEncode(res));
      Get.back();

      if (res['status'] == 200) {
        MySnackBar.successSnackBar(title: "Success", message: res['message'] ?? 'Receipt deleted');
        return true;
      } else {
        MySnackBar.warningSnackBar(title: "Failed", message: res['message'] ?? 'Failed to delete receipt');
      }
    }
    return false;
  }

  Future<void> fetchCategories() async {
    try {
      int? userId = await MySharedPref.readIntValue(AppConstants.userId);
      String? token = await MySharedPref.readStringValue(AppConstants.accessToken);
      if (token == null) {
        return;
      }
      final param = {'user_id': userId};

      final res = await _api.requestPost(
        url: Uri.parse(urlGetCategories),
        // replace with actual endpoint constant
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
          categories = (res["categories"] as List).whereType<String>().where((e) => e.isNotEmpty).toList();
          if (kDebugMode) log(categories.toString());
        }
      }
    } catch (e) {
    } finally {}
  }

  Future<void> getProfileData() async {
    try {
      int? userId = await MySharedPref.readIntValue(AppConstants.userId);
      String? token = await MySharedPref.readStringValue(AppConstants.accessToken);
      if (token == null) {
        return;
      }

      final param = {'user_id': userId};

      final res = await _api.requestPost(
        url: Uri.parse(urlGetProfile),
        // replace with actual endpoint constant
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

  Future<void> fetchInsights({required bool showLoader, required String month, required String year}) async {
    if (showLoader) insightsLoading.value = true;
    insightsError = null;

    String? token = await MySharedPref.readStringValue(AppConstants.accessToken);
    int? userId = await MySharedPref.readIntValue(AppConstants.userId);
    if (token == null) {
      insightsLoading.value = false;
      insightsError = null;
      return;
    }
    try {
      // replace with your real base url
      var param = {'user_id': userId, 'month': month.substring(0, 3), 'year': year};

      final resp = await ApiClients().requestPost(
        url: Uri.parse(urlGetInsights),
        parameters: jsonEncode(param),
        accessToken: token,
        context: Get.context,
      );

      if (resp != null) {
        // the API returns { "status":200, "data": { ... } }
        if (resp['status'] != 200) {
          throw Exception('API returned status ${resp['status']}');
        }

        final data = resp['data'] as Map<String, dynamic>;

        // Map summary
        totalReceipts = (data['total_receipts'] ?? 0) as int;
        categoriesCount = (data['categories'] ?? 0) as int;
        totalSpending = (data['total_spending'] ?? 0).toDouble();

        // Map categories
        final List<dynamic> cats = (data['spending_by_category'] ?? []) as List<dynamic>;
        insightsCategories = List<CategoryModel>.generate(cats.length, (i) {
          final c = cats[i] as Map<String, dynamic>;
          final amount = (c['total_amount_sum'] ?? 0).toDouble();
          final color = _colorPalette[i % _colorPalette.length];
          return CategoryModel(name: (c['category'] ?? 'Unknown').toString(), amount: amount, color: color);
        });

        // Map months
        final List<dynamic> monthsRaw = (data['last_5_months_data_list'] ?? []) as List<dynamic>;
        monthlySpendings = monthsRaw.map((m) {
          final mm = m as Map<String, dynamic>;
          return MonthlyModel(
            label: (mm['month'] ?? '').toString(),
            amount: (mm['spent'] ?? 0).toDouble(),
            color: _colorPalette[monthlySpendings.length % _colorPalette.length],
          );
        }).toList();

        // If API didn't give colors for months, assign from palette (ensure at least some months are present)
        for (int i = 0; i < monthlySpendings.length; i++) {
          monthlySpendings[i] = monthlySpendings[i].copyWith(color: _colorPalette[i % _colorPalette.length]);
        }

        // If totalSpending came back zero but categories exist, sum them (fallback)
        if (totalSpending == 0 && insightsCategories.isNotEmpty) {
          totalSpending = insightsCategories.fold(0.0, (s, c) => s + c.amount);
        }

        insightsLoading.value = false;
      }
    } catch (e) {
      insightsLoading.value = false;
      insightsError = e.toString();
    }
  }

  Future<bool> deleteAccount() async {
    String? token = await MySharedPref.readStringValue(AppConstants.accessToken);

    var param = {};
    final res = await _api.requestPost(
      url: Uri.parse(urlDeleteAccount),
      parameters: jsonEncode(param),
      context: Get.context!,
      showLoader: true,
      accessToken: token,
    );

    if (res != null) {
      if (kDebugMode) log(jsonEncode(res));

      if (res['status'] == 200) {
        showToast(res['msg']);
        return true;
      }
    }
    return false;
  }

  Future<bool> helpCenterApi(String message) async {
    String? token = await MySharedPref.readStringValue(AppConstants.accessToken);

    var param = {
      "message": message,
    };

    final res = await _api.requestPost(
      url: Uri.parse(urlHelpCenter),
      parameters: jsonEncode(param),
      context: Get.context!,
      showLoader: true,
      accessToken: token,
    );

    if (res != null) {
      if (kDebugMode) log(jsonEncode(res));

      if (res['status'] == 200) {
        return true;
      }
    }
    return false;
  }
}
