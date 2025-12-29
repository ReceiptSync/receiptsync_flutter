import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:get/get.dart';
import '../network/api_clients.dart';
import '../network/api_constant.dart';
import '../utils/constants.dart';
import '../utils/shared_prefs.dart';

class SubscriptionController extends GetxController {
  final ApiClients _api = ApiClients();

  var subscriptionData = Rxn<Map<String, dynamic>>();

  Future<bool> saveSubscription({required String productId, required String planType, required String receipt}) async {
    String? token = await MySharedPref.readStringValue(AppConstants.accessToken);

    final body = jsonEncode({
      "product_id": productId,
      "plan_type": planType,
      "platform": Platform.isAndroid ? "android" : "ios",
      "receipt": receipt,
    });

    try {
      final res = await _api.requestPost(
        url: Uri.parse("$baseUrl/api/save-subscription/"),
        parameters: body,
        context: Get.context,
        showLoader: true,
        accessToken: token,
      );

      if (res != null && res['status'] == "success") {
        return true;
      }
    } catch (e) {
      log("Save subscription error: $e");
    }
    return false;
  }

  Future<Map<String, dynamic>?> fetchSubscriptionStatus() async {
    String? token = await MySharedPref.readStringValue(AppConstants.accessToken);

    try {
      final res = await _api.requestGet(
        url: Uri.parse("$baseUrl/api/subscription-status/"),
        context: Get.context,
        showLoader: false,
        accessToken: token,
      );

      if (res != null) {
        subscriptionData.value = res;
        return res;
      }
    } catch (e) {
      log("Fetch subscription error: $e");
    }
    return null;
  }
}
