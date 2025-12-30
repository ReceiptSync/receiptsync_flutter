// import 'dart:io';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_doc_scanner/flutter_doc_scanner.dart';
// import 'package:get/get.dart';
// import 'package:google_mlkit_document_scanner/google_mlkit_document_scanner.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:receipt_sync/controllers/home_controller.dart';
// import 'package:receipt_sync/utils/assets.dart';
// import 'package:receipt_sync/utils/global.dart';
// import '../../../models/repsonse/scan_receipt_data_responseModel.dart';
// import '../../scanner_pages/extacting_data_from_image_screen.dart';
// import '../../scanner_pages/stitching_screen.dart';
// import '../history/receipt_details.dart';
//
// class HomeScreen extends StatefulWidget {
//   HomeScreen({super.key, required this.callBack});
//   Function(int) callBack;
//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }
//
// class _HomeScreenState extends State<HomeScreen> {
//   HomeController _homeController = Get.put(HomeController());
//
//   final DocumentScanner _scanner = DocumentScanner(
//     options: DocumentScannerOptions(mode: ScannerMode.base, isGalleryImport: true, documentFormat: DocumentFormat.jpeg, pageLimit: 5),
//   );
//
//   bool loading = false;
//
//   getData() async {
//     if (_homeController.homeScreenReceipts.isEmpty)
//       setState(() {
//         loading = true;
//       });
//
//     await _homeController.fetchHistory();
//
//     setState(() {
//       loading = false;
//     });
//   }
//
//   @override
//   void initState() {
//     // TODO: implement initState
//
//     getData();
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//                 child: Column(
//                   children: [
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Row(
//                           children: [
//                             ShaderMask(
//                               blendMode: BlendMode.srcIn,
//                               shaderCallback: (Rect bounds) {
//                                 return LinearGradient(
//                                   begin: Alignment.topRight,
//                                   end: Alignment.bottomLeft,
//                                   colors: [Colors.orange, Colors.deepPurple],
//                                 ).createShader(Rect.fromLTWH(0, -2, bounds.width, bounds.height));
//                               },
//                               child: Icon(Icons.receipt_long, color: Colors.purple.shade700, size: 30),
//                             ),
//                             const SizedBox(width: 6),
//                             Text(
//                               "ReceiptSync",
//                               style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.purple.shade700),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//
//                     const SizedBox(height: 28),
//
//                     Center(child: Image.asset(AppAssets.receiptIc, height: 200)),
//
//                     const SizedBox(height: 24),
//
//                     Row(
//                       children: [
//                         Expanded(
//                           child: InkWell(
//                             onTap: () async {
//                               if (Platform.isIOS) {
//                                 Get.bottomSheet(
//                                   Container(
//                                     padding: EdgeInsets.all(16),
//                                     decoration: BoxDecoration(
//                                       color: Colors.white,
//                                       borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//                                     ),
//                                     child: Column(
//                                       mainAxisSize: MainAxisSize.min,
//                                       children: [
//                                         Container(
//                                           height: 5,
//                                           width: 50,
//                                           margin: EdgeInsets.only(bottom: 15),
//                                           decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(10)),
//                                         ),
//                                         Text("Scan Document", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
//                                         SizedBox(height: 20),
//                                         ListTile(
//                                           leading: Icon(Icons.camera_alt, color: AppColors.primary),
//                                           title: Text("Scan from Camera"),
//                                           onTap: () async {
//                                             Get.back();
//                                             List<String>? images = await scanDocument();
//
//                                             if (images == null) {
//                                               return;
//                                             }
//                                             // Get.to(() => StitchingProcessingScreen(images: images));
//                                             Get.to(() => ExtractingReceiptScreen(images: images));
//                                           },
//                                         ),
//                                         ListTile(
//                                           leading: Icon(Icons.photo_library, color: Colors.green),
//                                           title: Text("Pick from Gallery"),
//                                           onTap: () async {
//                                             Get.back();
//                                             var image = await ImagePicker.platform.getImageFromSource(source: ImageSource.gallery);
//                                             if (image != null) {
//                                               Get.to(() => ExtractingReceiptScreen(images: [image.path]));
//                                               // Get.to(() => StitchingProcessingScreen(images: [image.path]));
//                                             }
//                                           },
//                                         ),
//                                         SizedBox(height: 10),
//                                       ],
//                                     ),
//                                   ),
//                                 );
//                               } else {
//                                 DocumentScanningResult result = await _scanner.scanDocument();
//                                 // final pdf = result.pdf; // A PDF object.
//                                 final images = result.images; // A list with the paths to the images.
//                                 if (images.isEmpty) {
//                                   return;
//                                 }
//                                 Get.to(() => ExtractingReceiptScreen(images: images));
//                                 // Get.to(() => StitchingProcessingScreen(images: images));
//                               }
//                             },
//                             child: _greenButton("Scan Receipt", CupertinoIcons.qrcode_viewfinder),
//                           ),
//                         ),
//                         // const SizedBox(width: 12),
//                         // Expanded(child: _greenButton("Camera", CupertinoIcons.camera_fill)),
//                       ],
//                     ),
//
//                     const SizedBox(height: 28),
//                   ],
//                 ),
//               ),
//
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 20),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       "Recent Receipts",
//                       style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primary),
//                     ),
//                     TextButton(
//                       onPressed: () {
//                         widget.callBack(1);
//                       },
//                       child: Text(
//                         "See All",
//                         style: TextStyle(fontSize: 14, color: AppColors.primary, fontWeight: FontWeight.w600),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               // const SizedBox(height: 16),
//               if (loading)
//                 SizedBox(
//                   height: Get.height * 0.2,
//                   child: Center(child: CircularProgressIndicator()),
//                 )
//               else if (_homeController.homeScreenReceipts.isEmpty)
//                 SizedBox(
//                   height: Get.height * 0.2,
//                   child: Center(
//                     child: Text("No Receipts Found", style: TextStyle(fontSize: 16, color: Colors.grey)),
//                   ),
//                 )
//               else
//                 SizedBox(
//                   height: Get.height * 0.2,
//                   child: ListView(
//                     padding: const EdgeInsets.symmetric(horizontal: 15),
//                     scrollDirection: Axis.horizontal,
//                     children: [
//                       for (int i = 0; i < _homeController.homeScreenReceipts.length; i++)
//                         _ReceiptCard(data: _homeController.homeScreenReceipts[i], currency: currency),
//                     ],
//                   ),
//                 ),
//
//               const SizedBox(height: 40),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _greenButton(String text, IconData icon) {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 14),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.topCenter,
//           end: Alignment.bottomCenter,
//           colors: [Colors.green.shade400, Colors.green.shade700],
//         ),
//         borderRadius: BorderRadius.all(Radius.circular(14)),
//         boxShadow: const [BoxShadow(color: Colors.black12, offset: Offset(0, 3), blurRadius: 6)],
//       ),
//       alignment: Alignment.center,
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(icon, color: Colors.white),
//           const SizedBox(width: 8),
//           Text(
//             text,
//             style: const TextStyle(fontSize: 15, color: Colors.white, fontWeight: FontWeight.w600),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class _ReceiptCard extends StatelessWidget {
//   ScanData data;
//   String currency;
//
//   _ReceiptCard({required this.data, required this.currency});
//
//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       borderRadius: BorderRadius.circular(18),
//       onTap: () {
//         Get.to(() => ReceiptDetailScreen(receipt: data, from: "detail"));
//       },
//       child: Container(
//         width: Get.width * 0.6,
//         margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
//         padding: const EdgeInsets.all(14),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(18),
//           boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3))],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           children: [
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Icon(Icons.receipt, size: 28, color: Colors.brown),
//                 const SizedBox(width: 6),
//                 Expanded(
//                   child: Text(data.merchantName ?? "", style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
//                 ),
//               ],
//             ),
//
//             const SizedBox(height: 6),
//             Text(
//               (data.currency == null || data.currency == "" ? currency : data.currency!.replaceAll(r"$", "\$")) +
//                   (data.totalAmount ?? 0.0).toString(),
//               style: const TextStyle(fontSize: 22, color: Colors.green, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 4),
//             Text(data.purchaseDate ?? "", style: const TextStyle(fontSize: 12, color: Colors.grey)),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// Future<List<String>?> scanDocument() async {
//   //by default way they fetch pdf for android and png for iOS
//   var scannedDocuments;
//   try {
//     scannedDocuments = await FlutterDocScanner().getScanDocuments(page: 5);
//   } on PlatformException {
//     scannedDocuments = null;
//   }
//   if (scannedDocuments != null) {
//     scannedDocuments.forEach((e) {
//       e.toString();
//     });
//     List<String> tempList = [];
//     for (var i in scannedDocuments) {
//       tempList.add(i.toString());
//     }
//     print(tempList.runtimeType);
//     // List<String> list = scannedDocuments.map((e) => e.toString()).toList();
//     // print(list.runtimeType);
//     return tempList;
//   } else {
//     return null;
//   }
// }

// subscription working
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_doc_scanner/flutter_doc_scanner.dart';
import 'package:get/get.dart';
import 'package:google_mlkit_document_scanner/google_mlkit_document_scanner.dart';
import 'package:image_picker/image_picker.dart';
import 'package:receipt_sync/controllers/home_controller.dart';
import 'package:receipt_sync/utils/assets.dart';
import 'package:receipt_sync/utils/global.dart';
import '../../../controllers/subscription_controller.dart';
import '../../../models/repsonse/scan_receipt_data_responseModel.dart';
import '../../scanner_pages/extacting_data_from_image_screen.dart';
import '../../scanner_pages/stitching_screen.dart';
import '../history/receipt_details.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key, required this.callBack});
  Function(int) callBack;
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  HomeController _homeController = Get.put(HomeController());
  SubscriptionController _subCtrl = Get.put(SubscriptionController());

  final DocumentScanner _scanner = DocumentScanner(
    options: DocumentScannerOptions(mode: ScannerMode.base, isGalleryImport: true, documentFormat: DocumentFormat.jpeg, pageLimit: 5),
  );

  bool loading = false;

  getData() async {
    if (_homeController.homeScreenReceipts.isEmpty)
      setState(() {
        loading = true;
      });

    await _homeController.fetchHistory();

    setState(() {
      loading = false;
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final res = await _subCtrl.fetchSubscriptionStatus();
      if (res != null) {
        checkSubscriptionStatus(res);
      }
    });
    getData();
    super.initState();
  }

  // subscription working
  void checkSubscriptionStatus(Map<String, dynamic> res) {
    final bool isActive = res['is_active'] ?? false;
    final DateTime? subscriptionEnd = res['subscription_end_date'] != null ? DateTime.parse(res['subscription_end_date']) : null;

    // If subscription is not active → block
    if (!isActive) {
      _showExpiredPopup();
      return;
    }

    // If subscription end date passed → block
    if (subscriptionEnd != null && DateTime.now().isAfter(subscriptionEnd)) {
      _showExpiredPopup();
      return;
    }

    // Otherwise user is active → do nothing
  }

  void _showExpiredPopup() {
    Get.dialog(
      AlertDialog(
        title: const Text("Subscription Expired"),
        content: const Text("Your subscription has ended. Please renew."),
        actions: [TextButton(onPressed: () => Get.back(), child: const Text("OK"))],
      ),
      barrierDismissible: false,
    );
  }

  void _showLastDayPopup() {
    Get.dialog(
      AlertDialog(
        title: const Text("Last Day"),
        content: const Text("Your subscription expires today."),
        actions: [TextButton(onPressed: () => Get.back(), child: const Text("OK"))],
      ),
    );
  }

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
                                            Get.to(() => ExtractingReceiptScreen(images: images));
                                          },
                                        ),
                                        ListTile(
                                          leading: Icon(Icons.photo_library, color: Colors.green),
                                          title: Text("Pick from Gallery"),
                                          onTap: () async {
                                            Get.back();
                                            var image = await ImagePicker.platform.getImageFromSource(source: ImageSource.gallery);
                                            if (image != null) {
                                              Get.to(() => ExtractingReceiptScreen(images: [image.path]));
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
                                Get.to(() => ExtractingReceiptScreen(images: images));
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
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primary),
                    ),
                    TextButton(
                      onPressed: () {
                        widget.callBack(1);
                      },
                      child: Text(
                        "See All",
                        style: TextStyle(fontSize: 14, color: AppColors.primary, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),

              // const SizedBox(height: 16),
              if (loading)
                SizedBox(
                  height: Get.height * 0.2,
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (_homeController.homeScreenReceipts.isEmpty)
                SizedBox(
                  height: Get.height * 0.2,
                  child: Center(
                    child: Text("No Receipts Found", style: TextStyle(fontSize: 16, color: Colors.grey)),
                  ),
                )
              else
                SizedBox(
                  height: Get.height * 0.2,
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    scrollDirection: Axis.horizontal,
                    children: [
                      for (int i = 0; i < _homeController.homeScreenReceipts.length; i++)
                        _ReceiptCard(data: _homeController.homeScreenReceipts[i], currency: currency),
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
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.green.shade400, Colors.green.shade700],
        ),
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
  ScanData data;
  String currency;

  _ReceiptCard({required this.data, required this.currency});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () {
        Get.to(() => ReceiptDetailScreen(receipt: data, from: "detail"));
      },
      child: Container(
        width: Get.width * 0.6,
        margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.receipt, size: 28, color: Colors.brown),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(data.merchantName ?? "", style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                ),
              ],
            ),

            const SizedBox(height: 6),
            Text(
              (data.currency == null || data.currency == "" ? currency : data.currency!.replaceAll(r"$", "\$")) +
                  (data.totalAmount ?? 0.0).toString(),
              style: const TextStyle(fontSize: 22, color: Colors.green, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(data.purchaseDate ?? "", style: const TextStyle(fontSize: 12, color: Colors.grey)),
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
