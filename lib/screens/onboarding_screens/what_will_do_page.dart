import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:receipt_sync/screens/auth/login_screen.dart';
import 'package:receipt_sync/utils/global.dart';

class WhatWillDoPage extends StatelessWidget {
  const WhatWillDoPage({super.key});

  Widget _checkRow(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // green check box
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            color: Colors.green[600],
            borderRadius: BorderRadius.circular(6),
            boxShadow: [
              BoxShadow(color: Colors.green[600]!, blurRadius: 4, offset: const Offset(0, 2)),
            ],
          ),
          child: const Icon(Icons.check, color: Colors.white, size: 18),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(fontSize: 16),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // Slight purple gradient background to match feel of the image.
    return Scaffold(
      backgroundColor: const Color(0xFFF7F5FF),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  "Here's what ReceiptSync will do for you:",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary, // deep purple
                  ),
                ),
                const SizedBox(height: 22),

                // Purple rounded card with inner white area and shadow
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    // gradient: const LinearGradient(
                    //   colors: [Color(0x66A97BFF), Color(0x00A97BFF)],
                    //   begin: Alignment.topLeft,
                    //   end: Alignment.bottomRight,
                    // ),
                    boxShadow: [
                      BoxShadow(color: Colors.purple.withOpacity(0.18), blurRadius: 18, offset: const Offset(0, 8)),
                    ],
                  ),
                  child: Container(
                    margin: const EdgeInsets.all(6), // inner white inset
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color:  AppColors.primary, width: 2),
                    ),
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Based on your answers:',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black87),
                        ),
                        const SizedBox(height: 12),
                        _checkRow('Save you ~8 hours per month'),
                        const SizedBox(height: 10),
                        _checkRow('Process 40+ receipts instantly'),
                        const SizedBox(height: 10),
                        _checkRow('Keep everything tax-ready'),
                        const SizedBox(height: 10),
                        _checkRow('Sync to your existing Google Sheets'),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 28),

                // Bold summary line
                RichText(
                  textAlign: TextAlign.center,
                  text: const TextSpan(
                    children: [
                      TextSpan(
                        text: "That's ",
                        style: TextStyle(fontSize: 20, color: Colors.black87),
                      ),
                      TextSpan(
                        text: "96 hours",
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.primary),
                      ),
                      TextSpan(
                        text: " back per year.",
                        style: TextStyle(fontSize: 20, color: Colors.black87),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'What could you do with that time?',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 15, fontStyle: FontStyle.italic, color: Colors.black54),
                ),

                const SizedBox(height: 28),

                // Purple gradient CTA button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      // TODO: wire up action
                   Get.off(()=> LoginScreen());
                    },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 0),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      elevation: 5,
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.purple.withOpacity(0.35),
                    ),
                    child: Ink(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppColors.primary, AppColors.primary],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Container(
                        alignment: Alignment.center,
                        constraints: const BoxConstraints(minHeight: 48),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              'START FREE TRIAL',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 0.6,color: Colors.white),
                            ),
                            SizedBox(width: 10),
                            Icon(Icons.arrow_forward_rounded,color: Colors.white,)
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
