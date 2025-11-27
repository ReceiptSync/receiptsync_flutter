import 'dart:ui';
import 'package:flutter/material.dart';

import 'global.dart';

class LoadingDialog {
  static void show(BuildContext context) {
    Future.delayed(const Duration(milliseconds: 100), () {
      FocusScope.of(context).unfocus();
    });
    showDialog(
      useRootNavigator: true,
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return PopScope(
          canPop: false,
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
            child: Dialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 0,
              backgroundColor: Colors.transparent,
              child: _dialogContent(),
            ),
          ),
        );
      },
    );
  }

  static Widget _dialogContent() {
    return Container(
      padding: const EdgeInsets.all(20),
      color: Colors.transparent,
      child: const Center(child: CircularProgressIndicator(color: AppColors.primary)),
    );
  }

  static void dismiss(BuildContext context) {
    Navigator.of(context, rootNavigator: true).pop();
    Future.delayed(const Duration(milliseconds: 100), () {
      FocusScope.of(context).unfocus();
    });
  }
}
