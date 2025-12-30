// new code working
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:get/get.dart';
import '../network/api_clients.dart';
import '../network/api_constant.dart';
import '../utils/constants.dart';
import '../utils/my_snackbars.dart';
import '../utils/shared_prefs.dart';

class SubscriptionController extends GetxController {
  final ApiClients _api = ApiClients();

  var subscriptionData = Rxn<Map<String, dynamic>>();

  /// SAVE SUBSCRIPTION
  Future<bool> saveSubscription({
    required String productId,
    required String planType,
    required String receipt,
    required DateTime purchaseDate,
  }) async {
    try {
      final token = await MySharedPref.readStringValue(AppConstants.accessToken);

      final payload = jsonEncode({
        "product_id": productId,
        "plan_type": planType,
        "platform": Platform.isAndroid ? "android" : "ios",
        "receipt": receipt,
        "purchase_date": purchaseDate.toIso8601String(),
      });

      final res = await _api.requestPost(
        url: Uri.parse(urlSaveSubscription),
        parameters: payload,
        context: Get.context,
        accessToken: token,
      );

      if (res != null && res['status'] == 200) {
        return true;
      }

      // MySnackBar.errorSnackBar(title: "Error", message: res?['msg'] ?? "Subscription failed");
      return false;
    } catch (e) {
      log("Subscription Error: $e");
      return false;
    }
  }

  /// FETCH SUBSCRIPTION STATUS
  Future<Map<String, dynamic>?> fetchSubscriptionStatus() async {
    try {
      final token = await MySharedPref.readStringValue(AppConstants.accessToken);

      final res = await _api.requestGet(url: Uri.parse(urlgetSubscription), context: Get.context, accessToken: token);

      if (res != null && res['status'] == 200) {
        subscriptionData.value = res;
        return res;
      }
    } catch (e) {
      log("Fetch subscription error: $e");
    }
    return null;
  }
}
