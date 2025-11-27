import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_mlkit_document_scanner/google_mlkit_document_scanner.dart';
import 'package:receipt_sync/screens/scanner_pages/stitching_screen.dart';
import 'package:receipt_sync/utils/assets.dart';
import 'package:receipt_sync/utils/global.dart';

class ReceiptSavedScreen extends StatelessWidget {
  final String merchant;
  final String date;
  final String amount;

   ReceiptSavedScreen({
    Key? key,
    required this.merchant,
    required this.date,
    required this.amount,
  }) : super(key: key);
  final DocumentScanner _scanner = DocumentScanner(
    options: DocumentScannerOptions(mode: ScannerMode.base, isGalleryImport: true, documentFormat: DocumentFormat.jpeg,pageLimit: 5),
  );
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // 🎉 Confetti background
          Positioned(
            top: 100,
            right: 0,
            left: 0,
            child: Image.asset(
              AppAssets.joyImg,    // <-- replace your asset
              fit: BoxFit.contain,
              repeat: ImageRepeat.noRepeat,
            ),
          ),

          SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Green Check Icon with Glow
                    // Container(
                    //   padding: const EdgeInsets.all(22),
                    //   decoration: BoxDecoration(
                    //     shape: BoxShape.circle,
                    //     color: green.withOpacity(0.12),
                    //   ),
                    //   child: Container(
                    //     padding: const EdgeInsets.all(16),
                    //     decoration: BoxDecoration(
                    //       shape: BoxShape.circle,
                    //       color: green.withOpacity(0.20),
                    //     ),
                    //     child: Container(
                    //       padding: const EdgeInsets.all(10),
                    //       decoration: BoxDecoration(
                    //         shape: BoxShape.circle,
                    //         color: Colors.white,
                    //         boxShadow: [
                    //           BoxShadow(
                    //             color: green.withOpacity(0.4),
                    //             blurRadius: 16,
                    //             spreadRadius: 4,
                    //           ),
                    //         ],
                    //       ),
                    //       child: Icon(
                    //         Icons.check,
                    //         color: green,
                    //         size: 48,
                    //       ),
                    //     ),
                    //   ),
                    // ),
                    Image.asset(
                      AppAssets.doneImg,    // <-- replace your asset
                      fit: BoxFit.contain,
                      repeat: ImageRepeat.noRepeat,
                    ),
                    const SizedBox(height: 32),

                    // Title
                    const Text(
                      "Receipt Saved!",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Subtitle
                    const Text(
                      "Your receipt has been added to Google Sheets successfully.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        color: Color(0xFF6E6E6E),
                        height: 1.4,
                      ),
                    ),

                    const SizedBox(height: 28),

                    // Receipt Summary Card
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 14,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          // Icon container
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF2F2F2),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              Icons.store_mall_directory_outlined,
                              size: 20,
                              color: Color(0xFF616161),
                            ),
                          ),

                          const SizedBox(width: 12),

                          // Merchant + date + amount
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  merchant,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF212121),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  date,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: Color(0xFF7E7E7E),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Text(
                            amount,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF212121),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Buttons Row
                    Row(
                      children: [
                        // View in Sheets (Green)
                        Expanded(
                          child: SizedBox(
                            height: 50,
                            child: ElevatedButton(
                              onPressed: () {
                                Get.back();
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(28),
                                ),
                              ),
                              child: const Text(
                                "Back to Home",
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 12),

                        // Scan Another (Purple)
                        Expanded(
                          child: SizedBox(
                            height: 50,
                            child: ElevatedButton(
                              onPressed: ()async  {
                                DocumentScanningResult result = await _scanner.scanDocument();
                                // final pdf = result.pdf; // A PDF object.
                                final images = result.images; // A list with the paths to the images.
                                if(images.isEmpty){
                                  return;
                                }
                                Get.off(()=>StitchingProcessingScreen(images: images));
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(28),
                                ),
                              ),
                              child: const Text(
                                "Scan Another",
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
