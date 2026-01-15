import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:receipt_sync/screens/bottomNavBar/history/select_sheet.dart';
import 'package:receipt_sync/utils/assets.dart';
import 'package:receipt_sync/utils/global.dart';

import '../../../utils/screen_tracker.dart';

class ExportToSheetsScreen extends StatefulWidget {
  const ExportToSheetsScreen({super.key});

  @override
  State<ExportToSheetsScreen> createState() => _ExportToSheetsScreenState();
}

class _ExportToSheetsScreenState extends State<ExportToSheetsScreen> {
  bool organizeByMonth = true;
  String selectedMonth = 'November 2025';
  int totalReceipts = 23;
  double totalAmount = 1247.89;


  @override
  void initState() {
    ScreenTracker.start(Get.currentRoute);
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    ScreenTracker.stop(Get.currentRoute);
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lightBackground = const Color(0xFFEFEFEF);
    final cardRadius = 14.0;

    return Scaffold(
      backgroundColor: lightBackground,
      appBar: AppBar(
        backgroundColor: lightBackground,
        elevation: 0,
        title: Text(
          'Export to Google Sheets',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500,fontSize: 18),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          child: Column(
            children: [
              // Table preview card
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(cardRadius),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x14000000),
                      offset: Offset(0, 6),
                      blurRadius: 12,
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(10),
                child: Column(
                  children: [
                    // simulated table (replace with actual image if you have one)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        padding: EdgeInsets.all(3),
                        // height: 160,
                        width: double.infinity,
                        child: Image.asset(AppAssets.sheetImg),
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Export Settings card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(cardRadius),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x12000000),
                      offset: Offset(0, 6),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    // Left: labels
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Export Settings',
                            style: TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600,
                                fontSize: 16),
                          ),
                          const SizedBox(height: 12),
                          _infoRow('Month:', selectedMonth),
                          const SizedBox(height: 8),
                          _infoRow('Total Receipts:', totalReceipts.toString()),
                          const SizedBox(height: 8),
                          _infoRow('Total Amount:', '\$${totalAmount.toStringAsFixed(2)}'),
                        ],
                      ),
                    ),

                    // Right: toggle + label
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        GestureDetector(
                          onTap: () => setState(() => organizeByMonth = !organizeByMonth),
                          child: Container(
                            decoration: BoxDecoration(
                              color: organizeByMonth ? AppColors.primary : Colors.grey.shade400,
                              borderRadius: BorderRadius.circular(300),
                              border: Border.all(
                                color: !organizeByMonth ? AppColors.primary : Colors.green,
                                width: 3,
                              ),
                            ),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              // height: 34,
                              width: Get.width * 0.16,
                              padding: EdgeInsets.symmetric(vertical: 3),
                              alignment: organizeByMonth ? Alignment.centerRight : Alignment.centerLeft,
                              child: Container(
                                height: 30,
                                width: 30,
                                alignment: Alignment.center,
                                margin: const EdgeInsets.symmetric(horizontal: 2),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                                child: Text( organizeByMonth ? "ON" : "OFF",style: TextStyle(color: AppColors.primary,fontSize: 13,fontWeight: FontWeight.w500),),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Organize\nby month',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                        ),
                      ],
                    )
                  ],
                ),
              ),

              const Spacer(),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _onExportPressed,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 6,
                  ),
                  child: Text(
                    'Export to Google Sheets',
                    style: const TextStyle(
                      fontSize: 16,
                      fontFamily: myFontFamily,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Row(
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 14, color: Colors.black54),
        ),
        SizedBox(width: 5,),
        Expanded(
          flex: 6,
          child: Text(
            value,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
        )
      ],
    );
  }

  void _onExportPressed() {
    Get.to(()=>SelectSpreadsheetScreen());
  }
}
