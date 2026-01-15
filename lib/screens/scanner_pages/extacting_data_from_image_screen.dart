import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_mlkit_document_scanner/google_mlkit_document_scanner.dart';
import 'package:image_picker/image_picker.dart';
import 'package:receipt_sync/controllers/home_controller.dart';
import 'package:receipt_sync/screens/scanner_pages/receipt_summary_page.dart';
import 'package:receipt_sync/utils/assets.dart';
import 'package:receipt_sync/utils/global.dart';

import '../../models/repsonse/scan_receipt_data_responseModel.dart';
import '../../network/api_clients.dart';
import '../../network/api_constant.dart';
import '../../utils/constants.dart';
import '../../utils/screen_tracker.dart';
import '../../utils/shared_prefs.dart';
import '../bottomNavBar/history/receipt_details.dart';
import '../bottomNavBar/home/home_screen.dart';

class ExtractingReceiptScreen extends StatefulWidget {
  const ExtractingReceiptScreen({Key? key,required this.images}) : super(key: key);
  final List<String> images;
  @override
  State<ExtractingReceiptScreen> createState() => _ExtractingReceiptScreenState();
}

class _ExtractingReceiptScreenState extends State<ExtractingReceiptScreen> {
  final DocumentScanner _scanner = DocumentScanner(
    options: DocumentScannerOptions(mode: ScannerMode.base, isGalleryImport: true, documentFormat: DocumentFormat.jpeg, pageLimit: 5),
  );

  ScanDataResponseModel? responseModel;
  bool isLoading = true;

  HomeController _homeController = Get.put(HomeController());
  @override
  void initState() {
    ScreenTracker.start(Get.currentRoute);
    hitExtractData();
    super.initState();
  }

  @override
  void dispose() {
    ScreenTracker.stop(Get.currentRoute);
    // TODO: implement dispose
    super.dispose();
  }

hitExtractData()async{
  setState(() {
    isLoading = true;
  });
  responseModel = await _homeController.extractData(widget.images);

  setState(() {
    isLoading = false;
  });
    if(responseModel!= null&&  responseModel!.status == 200){
      Get.off(
            () => ReceiptDetailScreen(
          receipt: responseModel!.data!,
          from: "scan",
              images: widget.images,
        ),
      );
    }
    }

  @override
  Widget build(BuildContext context) {

if(!isLoading){
      if(responseModel == null){
        return ErrorPage(
          title: 'Something went wrong',
          desc: 'Please try again later.',
          onRetry: (){
            hitExtractData();
          },
          retryButtonName: 'Retry',
          image: AppAssets.errorImg,
        );
      }else if(responseModel!.status == 502){
        return ErrorPage(
          title: 'Unable to Extract Receipt Data',
          desc: 'We couldn’t read the details from this receipt. Please try scanning again or upload a clearer image.',
          onRetry: () async {
            String  uniqueRouteName = DateTime.now().millisecondsSinceEpoch.toString();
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
                          Get.off(()=> ExtractingReceiptScreen(images: images),routeName: uniqueRouteName);
                        },
                      ),
                      ListTile(
                        leading: Icon(Icons.photo_library, color: Colors.green),
                        title: Text("Pick from Gallery"),
                        onTap: () async {
                          Get.back();
                          var image = await ImagePicker.platform.getImageFromSource(source: ImageSource.gallery);
                          if (image != null) {
                            Get.off(()=> ExtractingReceiptScreen(images: [image.path]),routeName: uniqueRouteName);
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
              Get.off(()=> ExtractingReceiptScreen(images: images),routeName: uniqueRouteName);
              // Get.to(() => StitchingProcessingScreen(images: images));
            }
          },
          retryButtonName: 'Re-Take',
          image: AppAssets.errorImg,
        );
      }
    }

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

class ErrorPage extends StatelessWidget {
   ErrorPage({super.key, required this.title, required this.desc, required this.onRetry, required this.image,required this.retryButtonName});
  String title;
  String desc;
  VoidCallback onRetry;
  String retryButtonName;
  String image;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(image,width: Get.width),
            SizedBox(height: 20),
            Text(
             title,
              textAlign: TextAlign.center,
              style: TextStyle(

                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 8),
            Text(
             desc,
              textAlign: TextAlign.center,
              style: TextStyle(
        color: Colors.grey.shade600,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onRetry,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF23884E),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child:  Text(
                  retryButtonName,
                  style: TextStyle(fontSize: 16, color: Colors.white, fontFamily: myFontFamily, fontWeight: FontWeight.w500),
                ),
              ),
            ),
        TextButton(onPressed: (){
          Get.back();
        }, child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0),
          child: Text('Cancel',style: TextStyle(
            decoration: TextDecoration.underline,

          ),),
        ))
          ],
        ),
      ),
    );
  }
}

