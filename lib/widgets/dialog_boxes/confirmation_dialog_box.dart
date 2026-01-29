import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../utils/global.dart';

class ConfirmationDialogBox extends StatefulWidget {
  final String? title;
  final String subtitle;
  final String? oulinedBtnName;
  final String? filledBtnName;
  final void Function()? onFilledBtnTap;
  final void Function()? onOutlinedBtnTap;
  final bool canPop;

  const ConfirmationDialogBox({super.key, this.title, required this.subtitle, this.onFilledBtnTap, this.onOutlinedBtnTap, this.oulinedBtnName, this.filledBtnName, this.canPop = true});

  @override
  State<ConfirmationDialogBox> createState() => _ConfirmationDialogBoxState();
}

class _ConfirmationDialogBoxState extends State<ConfirmationDialogBox> {
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: widget.canPop,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
        child: AlertDialog(
          surfaceTintColor: Colors.white,
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Text(widget.title ?? "alert".tr, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          content: Text(widget.subtitle),
          actions: [
            TextButton(
              onPressed: widget.onOutlinedBtnTap ?? () => Get.back(result: false),
              child: Text(widget.oulinedBtnName ?? 'cancel'.tr, style: TextStyle(fontFamily: myFontFamily, fontWeight: FontWeight.w600, color: AppColors.secondaryDark)),
            ),
            Material(
              color: Colors.transparent, // keep app background visible
              child: Ink(
                decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(12)),
                child: InkWell(
                  onTap: widget.onFilledBtnTap ?? () => Get.back(result: true),
                  borderRadius: BorderRadius.circular(12),
                  splashColor: Colors.white24,
                  // optional
                  highlightColor: Colors.white10,
                  // optional
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                    child: Text(widget.filledBtnName ?? "done".tr, style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                  ),
                ),
              ),
            ),
          ],
        ),
        // child: Diaif (kDebugMode) log(backgroundColor: Colors.transparent, elevation: 0, insetPadding: const EdgeInsets.symmetric(horizontal: 24.0), child: _dialogContent()),
      ),
    );
  }
}

// class ConfirmationDialogBox extends StatefulWidget {
//   final String title;
//   final String oulinedBtnName;
//   final String filledBtnName;
//   final void Function()? onFilledBtnTap;
//   final void Function()? onOutlinedBtnTap;
//   final Widget? iconWidget;
//   final IconData? icon;
//   final Color? checkBackgroundColor;
//
//   const ConfirmationDialogBox({
//     super.key,
//     this.checkBackgroundColor,
//     required this.title,
//     this.onFilledBtnTap,
//     this.onOutlinedBtnTap,
//     this.iconWidget,
//     this.icon,
//     this.oulinedBtnName = "No",
//     this.filledBtnName = "Yes",
//   });
//
//   @override
//   State<ConfirmationDialogBox> createState() => _ConfirmationDialogBoxState();
// }
//
// class _ConfirmationDialogBoxState extends State<ConfirmationDialogBox> {
//   @override
//   Widget build(BuildContext context) {
//     return BackdropFilter(
//       filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
//       child: Diaif (kDebugMode) log(backgroundColor: Colors.transparent, elevation: 0, insetPadding: const EdgeInsets.symmetric(horizontal: 24.0), child: _dialogContent()),
//     );
//   }
//
//   _dialogContent() {
//     return Stack(
//       clipBehavior: Clip.none, // Allow children to overflow
//       alignment: Alignment.topCenter, // Align children to the top center
//       children: [
//         // The main dialog body
//         Container(
//           margin: const EdgeInsets.only(top: 45), // Offset for the overlapping icon
//           padding: const EdgeInsets.only(
//             top: 60, // Space for the icon within the dialog
//             left: 24,
//             right: 24,
//             bottom: 24,
//           ),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(16), // Rounded corners for the dialog
//             // boxShadow: [
//             //   BoxShadow(
//             //     color: Colors.black.withOpacity(0.2), // Subtle shadow
//             //     spreadRadius: 2,
//             //     blurRadius: 10,
//             //     offset: const Offset(0, 5), // Changes position of shadow
//             //   ),
//             // ],
//           ),
//           child: Column(
//             mainAxisSize: MainAxisSize.min, // Wrap content tightly
//             children: [
//               Text(widget.title, textAlign: TextAlign.center, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.text)),
//               SizedBox(height: Get.height * 0.027),
//               Row(
//                 // spacing: Get.width * 0.2,
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   OutlinedButton(
//                     onPressed: widget.onOutlinedBtnTap ?? () => Navigator.pop(context, false),
//                     style: OutlinedButton.styleFrom(
//                       padding: EdgeInsets.symmetric(horizontal: Get.width * 0.1, vertical: 12),
//                       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
//                       side: BorderSide(width: 1.2, color: AppColors.primary),
//                     ),
//                     child: Text(
//                       widget.oulinedBtnName,
//                       // style: AppTextStyles.buttonText(context),
//                     ),
//                   ),
//                   ElevatedButton(
//                     onPressed: widget.onFilledBtnTap ?? () => Navigator.pop(context, true),
//                     style: ElevatedButton.styleFrom(padding: EdgeInsets.symmetric(horizontal: Get.width * 0.1, vertical: 12)),
//                     child: Text(widget.filledBtnName, style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//         // The circular icon
//         Positioned(
//           top: 0, // Position at the very top of the Stack
//           child: Container(
//             padding: EdgeInsets.all(8),
//             decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle),
//             child: Container(
//               width: Get.height * 0.097,
//               height: Get.height * 0.097,
//               alignment: Alignment.center,
//               decoration: BoxDecoration(
//                 color: widget.checkBackgroundColor ?? AppColors.secondary,
//                 shape: BoxShape.circle,
//                 boxShadow: [BoxShadow(color: Colors.black26, spreadRadius: 2, blurRadius: 8, offset: const Offset(0, 4))],
//               ),
//               child: widget.iconWidget ?? Icon(widget.icon ?? Icons.check, color: Colors.white, size: Get.height * 0.044),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
