import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:receipt_sync/screens/scanner_pages/receipt_summary_page.dart';
import 'package:receipt_sync/utils/assets.dart';
import 'package:receipt_sync/utils/global.dart';

import '../../network/api_clients.dart';
import '../../network/api_constant.dart';
import '../../utils/constants.dart';
import '../../utils/shared_prefs.dart';
import '../bottomNavBar/history/receipt_details.dart';

class ExtractingReceiptScreen extends StatefulWidget {
  const ExtractingReceiptScreen({Key? key,required this.images}) : super(key: key);
  final List<String> images;
  @override
  State<ExtractingReceiptScreen> createState() => _ExtractingReceiptScreenState();
}

class _ExtractingReceiptScreenState extends State<ExtractingReceiptScreen> {

  @override
  void initState() {
    super.initState();

    extractData();
    // Wait 2 seconds → navigate
    // Timer(const Duration(seconds: 2), () {
    //   if (!mounted) return;
    //   // Get.off(() =>  ReceiptReviewScreen(imageAsset: widget.images,));
    //
    //   Get.off(
    //         () => ReceiptDetailScreen(
    //       receipt: ReceiptDetail(
    //         merchant: 'Costco Wholesale',
    //         amount: '\$45.23',
    //         category: 'Groceries',
    //         paymentMethod: 'Cash',
    //         date: 'Nov 23, 2025',
    //         items: [
    //           Item(name: 'Kirkland Paper Towels', quantity: 1, price: 18.99),
    //           Item(name: 'Organic Eggs', quantity: 1, price: 6.49),
    //           Item(name: 'Milk', quantity: 1, price: 3.75),
    //         ],
    //         imageAsset: 'assets/images/image.png',
    //       ),
    //       from: "detail",
    //     ),
    //   );
    //
    // });
  }


  extractData()async {
    int? userId = await MySharedPref.readIntValue(AppConstants.userId);
    var param = {
      "user_id":userId
    };
    var images = {
      for(var i in widget.images)
      "scan_image": i.toString()
    };

    final res = await ApiClients().requestMultipart(url: Uri.parse(urlExtractReceiptData), param: param, context: context, showLoader: false,files: images);

    log(jsonEncode(res));

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              // --- Illustration (replace with your asset) ---
              SizedBox(
                height: 260,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 300,
                      height: 300,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            Color(0xFFEDE7F6),
                            Color(0xEDE7F6)

                          ],
                          stops: const [0.0, 1.0],
                        ),
                      ),
                    ),

                    Image.asset(
                    AppAssets.aiExtractImg,  // <-- Replace with your asset
                      width: 200,
                      fit: BoxFit.contain,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // --- Purple Loading Spinner ---
              SizedBox(
                width: 48,
                height: 48,
                child: CircularProgressIndicator(
                  strokeWidth: 4,
                  valueColor: AlwaysStoppedAnimation(AppColors.primary),
                ),
              ),

              const SizedBox(height: 28),

              // --- Title ---
              const Text(
                'Extracting receipt data...',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),

              const SizedBox(height: 8),

              // --- Subtitle ---
              const Text(
                'This usually takes 10–20 seconds',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF8E8E8E),
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
