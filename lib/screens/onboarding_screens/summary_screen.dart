import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:receipt_sync/utils/global.dart';

import '../auth/register_via_social.dart';

class SummaryScreen extends StatefulWidget {
  const SummaryScreen({super.key});

  @override
  State<SummaryScreen> createState() => _SummaryScreenState();
}

class _SummaryScreenState extends State<SummaryScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Container(
        width: double.infinity,
        height: 50,
        margin: EdgeInsets.only(bottom: 15, left: 15, right: 15),
        child: ElevatedButton(
          onPressed: () => Get.offAll(() => RegisterViaSocialScreen()),
          child: Text(
            "Continue",
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w500,fontFamily: myFontFamily, color: Colors.white),
          ),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 18),
            child: Column(
              spacing: 6,
              children: [
                // const SizedBox(height: 16),
                Center(child: Image.asset("assets/images/imagin_img.png", width: Get.width * 0.5)),
                const SizedBox(),
                Text(
                  'Imagine this...',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: Get.height * 0.028, fontWeight: FontWeight.bold, color: Colors.black),
                ),
                Text(
                  'Based on your answer ReceiptSync will:',
                  textAlign: TextAlign.start,
                  style: TextStyle(fontSize: Get.height * 0.02, fontWeight: FontWeight.w500, color: Colors.grey.shade600),
                ),
                const SizedBox(height: 12),
                Row(
                  spacing: 12,
                  children: [
                    Icon(Icons.check_box, color: Colors.green),
                    Expanded(
                      child: Text(
                        'Save you 8 hours per month (no more manual entry)',
                        textAlign: TextAlign.start,
                        style: TextStyle(fontSize: Get.height * 0.019, fontWeight: FontWeight.w500, color: Colors.black),
                      ),
                    ),
                  ],
                ),
                Row(
                  spacing: 12,
                  children: [
                    Icon(Icons.check_box, color: Colors.green),
                    Expanded(
                      child: Text(
                        'Never lose a receipt again (everything auto-backed up)',
                        textAlign: TextAlign.start,
                        style: TextStyle(fontSize: Get.height * 0.019, fontWeight: FontWeight.w500, color: Colors.black),
                      ),
                    ),
                  ],
                ),
                Row(
                  spacing: 12,
                  children: [
                    Icon(Icons.check_box, color: Colors.green),
                    Expanded(
                      child: Text(
                        'Be tax-ready year-round (organized by category)',
                        textAlign: TextAlign.start,
                        style: TextStyle(fontSize: Get.height * 0.019, fontWeight: FontWeight.w500, color: Colors.black),
                      ),
                    ),
                  ],
                ),
                Row(
                  spacing: 12,
                  children: [
                    Icon(Icons.check_box, color: Colors.green),
                    Expanded(
                      child: Text(
                        'Give you peace of mind (know exactly where your money goes)',
                        textAlign: TextAlign.start,
                        style: TextStyle(fontSize: Get.height * 0.019, fontWeight: FontWeight.w500, color: Colors.black),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  "That's 96 hours back per year.",
                  textAlign: TextAlign.start,
                  style: TextStyle(fontSize: Get.height * 0.021, fontWeight: FontWeight.bold, color: Colors.black),
                ),
                Text(
                  "What would you do with that time?",
                  textAlign: TextAlign.start,
                  style: TextStyle(fontSize: Get.height * 0.021, fontWeight: FontWeight.w500, color: Colors.black),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
