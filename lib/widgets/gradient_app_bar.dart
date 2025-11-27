import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../utils/global.dart';

class GradientAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;

  const GradientAppBar({super.key, required this.title, this.actions});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: Get.height * 0.2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(24))
      ),
      title: Text(title, style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18)),
      foregroundColor: Colors.white,
      centerTitle: !Navigator.canPop(context),
      elevation: 0,
      titleSpacing: 5,
      leadingWidth: 45,
      leading: Navigator.canPop(context) ? IconButton(
        icon: Padding(
          padding: const EdgeInsets.only(left: 10.0),
          child: Icon(Icons.arrow_back_ios_new_rounded, size: 22, color: Colors.white),
        ),
        onPressed: () => Navigator.of(context).pop(),
      ) : null,
      flexibleSpace: Container(decoration: BoxDecoration(borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)), gradient: AppColors.primaryGradient)),
      actions: actions,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(Get.height * 0.09);
}
