import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_doc_scanner/flutter_doc_scanner.dart';
import 'package:get/get.dart';
import 'package:google_mlkit_document_scanner/google_mlkit_document_scanner.dart';
import 'package:image_picker/image_picker.dart';
import 'package:receipt_sync/utils/assets.dart';
import 'package:receipt_sync/utils/global.dart';

import '../../../models/repsonse/scan_receipt_data_responseModel.dart';
import '../../scanner_pages/extacting_data_from_image_screen.dart';
import '../../scanner_pages/stitching_screen.dart';
import '../history/receipt_details.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final DocumentScanner _scanner = DocumentScanner(
    options: DocumentScannerOptions(mode: ScannerMode.base, isGalleryImport: true, documentFormat: DocumentFormat.jpeg, pageLimit: 5),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            ShaderMask(
                              blendMode: BlendMode.srcIn,
                              shaderCallback: (Rect bounds) {
                                return LinearGradient(
                                  begin: Alignment.topRight,
                                  end: Alignment.bottomLeft,
                                  colors: [Colors.orange, Colors.deepPurple],
                                ).createShader(Rect.fromLTWH(0, -2, bounds.width, bounds.height));
                              },
                              child: Icon(Icons.receipt_long, color: Colors.purple.shade700, size: 30),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              "ReceiptSync",
                              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.purple.shade700),
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 28),

                    Center(child: Image.asset(AppAssets.receiptIc, height: 200)),

                    const SizedBox(height: 24),

                    Row(
                      children: [
                        Expanded(
                          child: InkWell(
                            onTap: () async {
                              if (Platform.isIOS) {
                                Get.bottomSheet(
                                  Container(
                                    padding: EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                                    ),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Container(
                                          height: 5,
                                          width: 50,
                                          margin: EdgeInsets.only(bottom: 15),
                                          decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(10)),
                                        ),
                                        Text("Scan Document", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                                        SizedBox(height: 20),
                                        ListTile(
                                          leading: Icon(Icons.camera_alt, color: AppColors.primary),
                                          title: Text("Scan from Camera"),
                                          onTap: () async {
                                            Get.back();
                                            List<String>? images = await scanDocument();

                                            if (images == null) {
                                              return;
                                            }
                                            // Get.to(() => StitchingProcessingScreen(images: images));
                                            Get.to(()=> ExtractingReceiptScreen(images: images));
                                          },
                                        ),
                                        ListTile(
                                          leading: Icon(Icons.photo_library, color: Colors.green),
                                          title: Text("Pick from Gallery"),
                                          onTap: () async {
                                            Get.back();
                                            var image = await ImagePicker.platform.getImageFromSource(source: ImageSource.gallery);
                                            if (image != null) {
                                              Get.to(()=> ExtractingReceiptScreen(images: [image.path]));
                                              // Get.to(() => StitchingProcessingScreen(images: [image.path]));
                                            }
                                          },
                                        ),
                                        SizedBox(height: 10),
                                      ],
                                    ),
                                  ),
                                );
                              } else {
                                DocumentScanningResult result = await _scanner.scanDocument();
                                // final pdf = result.pdf; // A PDF object.
                                final images = result.images; // A list with the paths to the images.
                                if (images.isEmpty) {
                                  return;
                                }
                                Get.to(()=> ExtractingReceiptScreen(images: images));
                                // Get.to(() => StitchingProcessingScreen(images: images));
                              }
                            },
                            child: _greenButton("Scan Receipt", CupertinoIcons.qrcode_viewfinder),
                          ),
                        ),
                        // const SizedBox(width: 12),
                        // Expanded(child: _greenButton("Camera", CupertinoIcons.camera_fill)),
                      ],
                    ),

                    const SizedBox(height: 28),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Recent Receipts",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.purple.shade700),
                    ),
                    Text(
                      "See All",
                      style: TextStyle(fontSize: 14, color: Colors.purple.shade400, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              SizedBox(
                height: Get.height * 0.18,
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  scrollDirection: Axis.horizontal,
                  children: const [
                    _ReceiptCard(store: "Starbucks", amount: "\$8.50", time: "Today, 9:15 AM", icon: Icons.local_cafe),
                    _ReceiptCard(store: "Whole Foods", amount: "\$124.30", time: "Yesterday, 6:45 PM", icon: Icons.storefront),
                    _ReceiptCard(store: "Starbucks", amount: "\$8.50 +", time: "Today, 9:15 AM", icon: Icons.local_cafe),
                    _ReceiptCard(store: "Whole Foods", amount: "\$124.30", time: "Yesterday, 6:45 PM", icon: Icons.storefront),
                  ],
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _greenButton(String text, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.green.shade400, Colors.green.shade700]),
        borderRadius: BorderRadius.all(Radius.circular(14)),
        boxShadow: const [BoxShadow(color: Colors.black12, offset: Offset(0, 3), blurRadius: 6)],
      ),
      alignment: Alignment.center,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white),
          const SizedBox(width: 8),
          Text(
            text,
            style: const TextStyle(fontSize: 15, color: Colors.white, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _ReceiptCard extends StatelessWidget {
  final String store;
  final String amount;
  final String time;
  final IconData icon;

  const _ReceiptCard({required this.store, required this.amount, required this.time, required this.icon});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Get.to(
          () => ReceiptDetailScreen(
            receipt: ScanData(
              merchantName: 'Costco Wholesale',
              totalAmount: 45.23,
              category: 'Groceries',
              paymentMethod: 'Cash',
              purchaseDate: 'Nov 23, 2025',
              items: [
                Items(itemName: 'Kirkland Paper Towels', quantity: 1, totalPrice: 18.99),
                Items(itemName: 'Organic Eggs', quantity: 1, totalPrice: 6.49),
                Items(itemName: 'Milk', quantity: 1, totalPrice: 3.75),
              ],

            ),
            from: "edit",
          ),
        );
      },
      child: Container(
        width: Get.width * 0.5,
        margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(icon, size: 28, color: Colors.brown),
                const SizedBox(width: 6),
                Text(store, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
              ],
            ),

            const SizedBox(height: 6),
            Text(
              amount,
              style: const TextStyle(fontSize: 22, color: Colors.green, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(time, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}

Future<List<String>?> scanDocument() async {
  //by default way they fetch pdf for android and png for iOS
  var scannedDocuments;
  try {
    scannedDocuments = await FlutterDocScanner().getScanDocuments(page: 5);
  } on PlatformException {
    scannedDocuments = null;
  }
  if (scannedDocuments != null) {
    scannedDocuments.forEach((e) {
      e.toString();
    });
    List<String> tempList = [];
    for (var i in scannedDocuments) {
      tempList.add(i.toString());
    }
    print(tempList.runtimeType);
    // List<String> list = scannedDocuments.map((e) => e.toString()).toList();
    // print(list.runtimeType);
    return tempList;
  } else {
    return null;
  }
}
