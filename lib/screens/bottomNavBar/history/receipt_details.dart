import 'dart:convert';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:receipt_sync/models/repsonse/scan_receipt_data_responseModel.dart';
import 'package:receipt_sync/screens/auth/connect_google_account_page.dart';
import 'package:receipt_sync/screens/auth/login_screen.dart';
import 'package:receipt_sync/utils/global.dart';
import 'package:shimmer/shimmer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../controllers/home_controller.dart';
import '../../../network/api_constant.dart';
import '../../../utils/constants.dart';
import '../../../utils/screen_tracker.dart';
import '../../../utils/shared_prefs.dart';
import '../../scanner_pages/receipt_saved_screen.dart';
import 'edit_receipt_details.dart';
import 'edit_receipt_items_page.dart';

class ReceiptDetailScreen extends StatefulWidget {
  ScanData receipt;
  List<String>? images;
  final String from;

  ReceiptDetailScreen({super.key, required this.receipt, required this.from, this.images});

  @override
  State<ReceiptDetailScreen> createState() => _ReceiptDetailScreenState();
}

class _ReceiptDetailScreenState extends State<ReceiptDetailScreen> {
  HomeController _homeController = Get.put(HomeController());

  Future<void> _openEditItems() async {
    // push EditItemsPage and wait for returned updated list
    final result = await Navigator.of(
      context,
    ).push<List<Items>>(MaterialPageRoute(builder: (_) => EditItemsPage(items: widget.receipt.items!)));

    if (result != null) {
      setState(() {
        widget.receipt.items = result;
      });
      // TODO: persist changes to your ReceiptDetail or backend if needed
    }
  }

  @override
  void initState() {
    ScreenTracker.start(Get.currentRoute);
    // TODO: implement initState
   if(kDebugMode)  print(jsonEncode(widget.receipt.toJson()));
    super.initState();
  }

  @override
  void dispose() {
    ScreenTracker.stop(Get.currentRoute);
    // TODO: implement dispose
    super.dispose();
  }

  void _onDeleteReceipt() {
    // show confirmation or perform sign out
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Receipt'),
        content: const Text('Are you sure you want to delete this receipt?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          TextButton(
            onPressed: () async {
              Navigator.pop(ctx);
              // final _result = await
              await _homeController.deleteReceiptFun(widget.receipt.merchantId.toString(), showLoader: true);
              // if (_result) {
              // }
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final radius = 12.0;
    return Scaffold(
      backgroundColor: const Color(0xFFF7F6FA),
      body: SafeArea(
        child: Column(
          children: [
            // Top app bar row
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 12),
              child: Row(
                children: [
                  // back
                  InkWell(
                    onTap: () => Navigator.of(context).pop(),
                    borderRadius: BorderRadius.circular(20),
                    child: const Padding(padding: EdgeInsets.all(6.0), child: Icon(Icons.arrow_back, size: 25)),
                  ),
                  const Spacer(),
                  if (widget.from == 'detail')
                    Center(
                      child: TextButton(
                        onPressed: () {
                          // if (kDebugMode) log("Google Sheet URL: ${widget.receipt.googleSheetUrl}");
                          if (widget.receipt.googleSheetUrl == null || widget.receipt.googleSheetUrl == "") {
                            showToast("No Google Sheet found");
                            return;
                          }
                          launchUrl(Uri.parse(widget.receipt.googleSheetUrl!));
                        },
                        child: const Text(
                          'View in Google Sheets',
                          style: TextStyle(color: Color(0xFF6D2DAA), fontWeight: FontWeight.w500),
                        ),
                      ),
                    ),
                  // edit
                  // const SizedBox(width: 5),
                  const Spacer(),
                  // delete
                  if (widget.from == 'detail')
                    InkWell(
                      onTap: _onDeleteReceipt,
                      borderRadius: BorderRadius.circular(20),
                      child: Padding(padding: EdgeInsets.all(6.0), child: Icon(CupertinoIcons.delete, size: 24)),
                    ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Image preview card
                    Container(
                      width: double.infinity,
                      height: Get.height * 0.27,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(radius),
                        boxShadow: const [BoxShadow(color: Color(0x1A000000), blurRadius: 12, offset: Offset(0, 6))],
                      ),
                      child: CarouselSlider.builder(
                        itemCount: widget.receipt.images!.length,
                        options: CarouselOptions(
                          viewportFraction: 0.9,
                          enableInfiniteScroll: false,
                          enlargeCenterPage: false,
                          height: double.infinity,
                        ),
                        itemBuilder: (context, index, realIndex) {
                          return Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                child: InkWell(
                                  onTap: () {
                                    if (widget.from != "scan") {
                                      launchUrl(Uri.parse(mediaBaseUrl + widget.receipt.images![index]));
                                    }
                                  },
                                  child: Card(
                                    elevation: 2,
                                    clipBehavior: Clip.antiAlias,
                                    child: widget.from == "scan"
                                        ? Image.file(File(widget.images![index]))
                                        : CachedNetworkImage(
                                            imageUrl: mediaBaseUrl + widget.receipt.images![index],
                                            fit: BoxFit.contain,
                                            progressIndicatorBuilder: (context, _, progress) {
                                              return Shimmer.fromColors(
                                                child: Container(
                                                  width: double.infinity,
                                                  height: double.infinity,
                                                  color: Colors.transparent,
                                                ),
                                                baseColor: Colors.grey.shade300,
                                                highlightColor: Colors.grey.shade100,
                                              );
                                            },
                                            errorWidget: (ctx, s, d) {
                                              return Icon(Icons.broken_image);
                                            },
                                          ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 18),

                    // Transaction Details title
                    Row(
                      children: [
                        const Text('Transaction Details', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                        Spacer(),
                        if (widget.from == 'scan')
                          InkWell(
                            onTap: () async {
                              await Navigator.of(
                                context,
                              ).push(MaterialPageRoute(builder: (_) => EditTransactionScreen(initial: widget.receipt)));
                              setState(() {});
                            },
                            borderRadius: BorderRadius.circular(20),
                            child: Padding(padding: EdgeInsets.all(6.0), child: Icon(Icons.edit_outlined, size: 20)),
                          ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    // Details container
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(radius),
                        boxShadow: const [BoxShadow(color: Color(0x0F000000), blurRadius: 8, offset: Offset(0, 4))],
                      ),
                      child: Column(
                        children: [
                          _detailRow(
                            label: 'Merchant',
                            value: widget.receipt.merchantName ?? "",
                            // leadingIcon: Icon(Icons.logo_dev, size: 25)
                          ),
                          _divider(),
                          _detailRow(
                            label: 'Amount',
                            value:
                                "${((widget.receipt.currency == null || widget.receipt.currency == "" ? currency : widget.receipt.currency!.replaceAll(r"$", "\$")) + (widget.receipt.totalAmount ?? 0).toString())}",
                            valueStyle: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          _divider(),
                          _detailRow(
                            label: 'Category',
                            value: widget.receipt.category ?? "",
                            // leadingIcon: Icon(Icons.shopping_cart, size: 25)
                          ),
                          _divider(),
                          _detailRow(label: 'Payment Method', value: widget.receipt.paymentMethod ?? ""),
                          _divider(),
                          _detailRow(label: 'Date', value: widget.receipt.purchaseDate ?? ""),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    // Items Purchased
                    Row(
                      children: [
                        const Text('Items Purchased', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                        Spacer(),
                        if (widget.from == 'scan')
                          InkWell(
                            onTap: () {
                              _openEditItems();
                            },
                            borderRadius: BorderRadius.circular(20),
                            child: Padding(padding: EdgeInsets.all(6.0), child: Icon(Icons.edit_outlined, size: 20)),
                          ),
                      ],
                    ),

                    const SizedBox(height: 8),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(radius),
                        boxShadow: const [BoxShadow(color: Color(0x0F000000), blurRadius: 8, offset: Offset(0, 4))],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ...List.generate(
                            widget.receipt.items!.length,
                            (index) =>
                                Text(widget.receipt.items![index].toString(), style: const TextStyle(fontSize: 14, color: Colors.black87)),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    if (widget.from == 'scan')
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () async {
                            int? userId = await MySharedPref.readIntValue(AppConstants.userId);
                            bool isGoogleConnected = await MySharedPref.readBooleanValue(AppConstants.isGoogleConnected) ?? false;
                            void goToReceipt() async {
                              bool exported = await _homeController.exportToSheets(widget.receipt);
                              if (exported) {
                                Get.off(
                                  () => ReceiptSavedScreen(
                                    merchant: widget.receipt.merchantName ?? "",
                                    date: widget.receipt.purchaseDate ?? "",
                                    amount: (widget.receipt.totalAmount ?? 0).toString(),
                                  ),
                                );
                              }
                            }

                            if (userId == null) {
                              Get.to(() => LoginScreen())!.then((_) async {
                                bool? connected = await MySharedPref.readBooleanValue(AppConstants.isGoogleConnected);
                                if (connected == true) goToReceipt();
                              });
                              return;
                            }

                            if (!isGoogleConnected) {
                              Get.to(() => ConnectGoogleAccountScreen())!.then((_) async {
                                bool? connected = await MySharedPref.readBooleanValue(AppConstants.isGoogleConnected);
                                if (connected == true) goToReceipt();
                              });
                              return;
                            }
                            goToReceipt();
                          },

                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF23884E),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                          child: const Text(
                            'Export to Sheets',
                            style: TextStyle(fontSize: 16, color: Colors.white, fontFamily: myFontFamily, fontWeight: FontWeight.w500),
                          ),
                        ),
                      ),

                    const SizedBox(height: 5),

                    //
                    // if (widget.from == 'detail')
                    //   Center(
                    //     child: TextButton(
                    //       onPressed: () {
                    //         // if (kDebugMode) log("Google Sheet URL: ${widget.receipt.googleSheetUrl}");
                    //         if (widget.receipt.googleSheetUrl == null || widget.receipt.googleSheetUrl == "") {
                    //           showToast("No Google Sheet found");
                    //           return;
                    //         }
                    //         launchUrl(Uri.parse(widget.receipt.googleSheetUrl!));
                    //       },
                    //       child: const Text(
                    //         'View in Google Sheets',
                    //         style: TextStyle(color: Color(0xFF6D2DAA), fontWeight: FontWeight.w500),
                    //       ),
                    //     ),
                    //   ),
                    //
                    const SizedBox(height: 26),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _divider() => const Divider(height: 0.5, thickness: 0.5, color: Color(0xFFCDCDCD));

  Widget _detailRow({required String label, required String value, Widget? leadingIcon, Widget? trailing, TextStyle? valueStyle}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: Text(label, style: const TextStyle(fontSize: 15, color: Colors.black54)),
          ),
          if (leadingIcon != null) ...[leadingIcon, const SizedBox(width: 5)],
          if (trailing != null) trailing else Text(value, style: valueStyle ?? const TextStyle(fontSize: 15, color: Colors.black87)),
        ],
      ),
    );
  }
}
