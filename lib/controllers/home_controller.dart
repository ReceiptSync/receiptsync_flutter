import 'dart:convert';
import 'dart:developer';

import 'package:get/get.dart';

import '../models/repsonse/scan_receipt_data_responseModel.dart';
import '../network/api_clients.dart';
import '../network/api_constant.dart';
import '../screens/bottomNavBar/history/receipt_details.dart';
import '../utils/constants.dart';
import '../utils/shared_prefs.dart';

class HomeController extends GetxController{


 Future<int?> extractData(List<String> imagesPath)async {
    int? userId = await MySharedPref.readIntValue(AppConstants.userId);
    var param = {
      "user_id":userId
    };
    var images = {
      for(var i in imagesPath)
        "scan_image": i.toString()
    };

    final res = await ApiClients().requestMultipart(url: Uri.parse(urlExtractReceiptData), param: param, context: Get.context!, showLoader: false,files: images);

    if(res != null) {
      log(jsonEncode(res));
      ScanDataResponseModel responseModel = ScanDataResponseModel.fromJson(res);
      if(responseModel.status == 200){
        Get.off(
              () => ReceiptDetailScreen(
            receipt: responseModel.data!,
            from: "scan",
          ),
        );
      }
      return responseModel.status;
    }
    return null;
  }

  Future<bool> exportToSheets(ScanData receipt)async {
    int? userId = await MySharedPref.readIntValue(AppConstants.userId);
    String? token = await MySharedPref.readStringValue(AppConstants.accessToken);

    var param = {
      "user_id":userId,
     "data": receipt.toJson()
    };
    final res = await ApiClients().requestPost(url: Uri.parse(urlExportToExcel), parameters: jsonEncode(param), context: Get.context!, showLoader: true,accessToken: token);

    if(res != null) {
      log(jsonEncode(res));

      if(res['status'] == 200){
       return true;
      }

    }
    return false;
  }
}