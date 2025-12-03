import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/src/snackbar/snackbar_controller.dart';

bool showingSnackbar = false;
class MySnackBar{

  static  successSnackBar({
    required String title,
    required String message,
  }) {
    if(showingSnackbar){
      return;
    }
    Future.delayed(Duration(seconds: 2),()=> showingSnackbar = false);
    showingSnackbar = true;
    return Get.snackbar(
      '',
      '',
      snackPosition: SnackPosition.TOP,
      // backgroundColor: MyColor.colorSuccess,
      backgroundGradient: LinearGradient(colors: [
        Colors.green.shade700,
        Colors.green.withOpacity(0.7),
      ], end: Alignment.centerRight, begin: Alignment.centerLeft),
      backgroundColor: Colors.white70,
      margin: EdgeInsets.only(right: 12, left: 12, top: 24),

      dismissDirection: DismissDirection.horizontal,
      // duration: Duration(seconds: 2),
      titleText: title == ''
          ? Offstage()
          : Text(
        title,
        textAlign: TextAlign.start,
        style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: Get.height * 0.022,
            // fontFamily: AppTexts.fontRingbearer,
            color: Colors.white),
      ),
      messageText: Container(
        margin: EdgeInsets.only(bottom: 4),
        child: Text(
          message,
          textAlign: TextAlign.start,
          style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: Get.height * 0.017,
              // fontFamily: AppTexts.fontSFPro,
              color: Colors.white),
        ),
      ),
    );


  }

  static  warningSnackBar({
    required String title,
    required String message,
  }) {
    if(showingSnackbar){
      return;
    }
    Future.delayed(Duration(seconds: 2),()=> showingSnackbar = false);
    showingSnackbar = true;
    return Get.snackbar(
      '',
      '',
      snackPosition: SnackPosition.TOP,
      backgroundColor: Color(0xD8FCC764),
      // padding: EdgeInsets.symmetric(horizontal: 21, vertical: 8),
      margin: EdgeInsets.only(right: 12, left: 12, top: 24),
      dismissDirection: DismissDirection.horizontal,
      titleText: title == ''
          ? Offstage()
          : Text(
        title,
        textAlign: TextAlign.start,
        style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: Get.height * 0.022,
            // fontFamily: AppTexts.fontRingbearer,
            color: Colors.grey.shade900),
      ),
      messageText: Container(
        margin: EdgeInsets.only(bottom: 4),
        child: Text(
          message,
          textAlign: TextAlign.start,
          style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: Get.height * 0.017,
              // fontFamily: AppTexts.fontSFPro,
              color: Colors.grey.shade900),
        ),
      ),
    );

  }

  static  errorSnackBar({
    required String title,
    required String message,
  }) {
    if(showingSnackbar){
      return;
    }
    Future.delayed(Duration(seconds: 2),()=> showingSnackbar = false);
    showingSnackbar = true;
    return Get.snackbar(
      '',
      '',
      snackPosition: SnackPosition.TOP,
      // backgroundColor: MyColor.colorError,
      backgroundGradient: LinearGradient(colors: [
        Colors.red.shade700,
        Colors.red.withOpacity(0.7),
      ], end: Alignment.centerRight, begin: Alignment.centerLeft),
      backgroundColor: Colors.white70,
      margin: EdgeInsets.only(right: 12, left: 12, top: 24),borderRadius: 20,
      dismissDirection: DismissDirection.horizontal,
      titleText: title == ''
          ? Offstage()
          : Text(
        title,
        textAlign: TextAlign.start,
        style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: Get.height * 0.022,
            // fontFamily: AppTexts.fontRingbearer,
            color: Colors.white),
      ),
      messageText: Container(
        margin: EdgeInsets.only(bottom: 4),
        child: Text(
          message,
          textAlign: TextAlign.start,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: Get.height * 0.017,
            // fontFamily: AppTexts.fontSFPro,
            color: Colors.white,
          ),
        ),
      ),
    );

  }
}