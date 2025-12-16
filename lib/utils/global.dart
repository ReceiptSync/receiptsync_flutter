import 'dart:io';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:receipt_sync/utils/shared_prefs.dart';

import 'constants.dart';

bool isLogin = true;

class AppColors {
  static const Color primary = Colors.deepPurple;
  static const Color primaryLight = Color(0xFFABF6B8);
  static const Color primaryDark = Color(0xFF10B225);
  static const Color primaryBg = Color(0xFFF4F4F4);

  static const Color secondary = Color(0xFF055E80);
  static const Color secondaryLight = Color(0xFF5BBCE1);
  static const Color secondaryDark = Color(0xFF00445F);

  static const Color text = Color(0xFF333333);
  static const Color success = Color(0xFF00EB2B);
  static const Color warning = Color(0xFFFF9F43);
  static const Color error = Color(0xFFD21313);

  static const LinearGradient primaryGradient = LinearGradient(colors: [AppColors.secondary, AppColors.primary]);
  static const LinearGradient primaryVerticalGradient = LinearGradient(end: Alignment.bottomCenter, begin: Alignment.topCenter, colors: [AppColors.primary, AppColors.secondary]);
}

Map<int, Color> color = {
  50: Color.fromRGBO(5, 94, 128, .1),
  100: Color.fromRGBO(5, 94, 128, .2),
  200: Color.fromRGBO(5, 94, 128, .3),
  300: Color.fromRGBO(5, 94, 128, .4),
  400: Color.fromRGBO(5, 94, 128, .5),
  500: Color.fromRGBO(5, 94, 128, .6),
  600: Color.fromRGBO(5, 94, 128, .7),
  700: Color.fromRGBO(5, 94, 128, .8),
  800: Color.fromRGBO(5, 94, 128, .9),
  900: Color.fromRGBO(5, 94, 128, 1.0),
};

MaterialColor customSwatch = MaterialColor(0xFF055E80, color);

const String myFontFamily = "SFPro";

Future<bool?> isInternetAvailable() async {
  try {
    final result = await InternetAddress.lookup('google.com');
    return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
  } on SocketException {
    return false;
  }
}

String removeEmojis(String text) {
  return text.replaceAll(RegExp(r'[\u{1F300}-\u{1FAFF}\u{2600}-\u{26FF}]', unicode: true), '').trim();
}

showToast(String msg) async {
  await Fluttertoast.showToast(msg: msg, toastLength: Toast.LENGTH_LONG, gravity: ToastGravity.BOTTOM, backgroundColor: AppColors.secondary, textColor: Colors.white, fontSize: 16);
}

Widget primaryButton({required String title, required onPressed}) {
  return Row(
    children: [
      Expanded(
        child: MaterialButton(
          onPressed: onPressed,
          color: AppColors.primary,
          textColor: Colors.white,
          elevation: 1,
          padding: EdgeInsets.symmetric(vertical: 11),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
          child: Text(title, style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16)),
        ),
      ),
    ],
  );
}

Widget gradientIcon({required IconData icon, required double size}) {
  return ShaderMask(
    blendMode: BlendMode.srcIn,
    shaderCallback: (Rect bounds) {
      return LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [AppColors.primary, AppColors.primary, AppColors.secondaryDark],
      ).createShader(Rect.fromLTWH(0, -2, bounds.width, bounds.height));
    },
    child: Icon(icon, size: size),
  );
}

Widget gradientImageIcon({required String icon, required double size}) {
  return ShaderMask(
    blendMode: BlendMode.srcIn,
    shaderCallback: (Rect bounds) {
      return LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [AppColors.primary, AppColors.primary, AppColors.secondaryDark],
      ).createShader(Rect.fromLTWH(0, -2, bounds.width, bounds.height));
    },
    child: ImageIcon(AssetImage(icon), size: size),
  );
}

String currency = "\$";

Future<String> getCurrencySymbol() async {
  currency = await MySharedPref.readStringValue(AppConstants.currencySymbol) ?? "\$";
  return currency;
}

class GradientText extends StatelessWidget {
  const GradientText(this.text, {this.gradient, this.style});

  final String text;
  final TextStyle? style;
  final Gradient? gradient;

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (bounds) => (gradient ?? LinearGradient(colors: [AppColors.primary, AppColors.secondary], end: Alignment.bottomCenter, begin: Alignment.topCenter)).createShader(
        Rect.fromLTWH(0, 0, bounds.width, bounds.height),
      ),
      child: Text(text, style: style),
    );
  }
}
