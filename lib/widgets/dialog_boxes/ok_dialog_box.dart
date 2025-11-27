import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../utils/global.dart';

class OkDialogBox extends StatefulWidget {
  final String title;
  final bool showOkBtn;
  final void Function()? onOkTap;
  final Widget? icon;
  final Color? checkBackgroundColor;

  const OkDialogBox({super.key, this.checkBackgroundColor, required this.title, this.icon, this.showOkBtn = true, this.onOkTap});

  @override
  State<OkDialogBox> createState() => _OkDialogBoxState();
}

class _OkDialogBoxState extends State<OkDialogBox> {
  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
      child: Dialog(backgroundColor: Colors.transparent, elevation: 0, insetPadding: const EdgeInsets.symmetric(horizontal: 24.0), child: _dialogContent()),
    );
  }

  _dialogContent() {
    return Stack(
      clipBehavior: Clip.none, // Allow children to overflow
      alignment: Alignment.topCenter, // Align children to the top center
      children: [
        // The main dialog body
        Container(
          margin: const EdgeInsets.only(top: 45), // Offset for the overlapping icon
          padding: const EdgeInsets.only(
            top: 60, // Space for the icon within the dialog
            left: 24,
            right: 24,
            bottom: 24,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16), // Rounded corners for the dialog
            // boxShadow: [
            //   BoxShadow(
            //     color: Colors.black.withOpacity(0.2), // Subtle shadow
            //     spreadRadius: 2,
            //     blurRadius: 10,
            //     offset: const Offset(0, 5), // Changes position of shadow
            //   ),
            // ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min, // Wrap content tightly
            children: [
              Text(widget.title, textAlign: TextAlign.center, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.text)),
              SizedBox(height: 12),
              if (widget.showOkBtn)
                ElevatedButton(onPressed: widget.onOkTap ?? () => Navigator.pop(context, true), child: Text("OK", style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white))),
            ],
          ),
        ),
        // The circular icon
        Positioned(
          top: 0, // Position at the very top of the Stack
          child: Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle),
            child: Container(
              width: 90, // Diameter of the circle
              height: 90,
              decoration: BoxDecoration(
                color: widget.checkBackgroundColor ?? AppColors.secondary,
                shape: BoxShape.circle, // Make it a perfect circle
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), spreadRadius: 2, blurRadius: 8, offset: const Offset(0, 4))],
              ),
              child:
                  widget.icon ??
                  Icon(
                    Icons.check, // Checkmark icon
                    color: Colors.white,
                    size: Get.height * 0.05, // Size of the checkmark icon
                  ),
            ),
          ),
        ),
      ],
    );
  }
}
