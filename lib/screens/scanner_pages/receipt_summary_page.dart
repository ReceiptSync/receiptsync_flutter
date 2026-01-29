import 'dart:developer';
import 'dart:io';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:receipt_sync/screens/scanner_pages/receipt_saved_screen.dart';
import 'package:receipt_sync/utils/global.dart';

class ReceiptReviewScreen extends StatelessWidget {
  final List<String> imageAsset;
  final String merchant;
  final String amount;
  final String date;
  final String category;

  const ReceiptReviewScreen({
    Key? key,
    required this.imageAsset,
    this.merchant = 'Costco Wholesale',
    this.amount = '\$45.23',
    this.date = 'Nov 23, 2025',
    this.category = 'Groceries',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
if (kDebugMode) log(imageAsset.first);
    return Scaffold(
    appBar: AppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          child: Column(
            children: [
              // Image card
            Center(
              child: Container(
                width: double.infinity,
                constraints: const BoxConstraints(maxWidth: 520),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                  border: Border.all(color: Colors.white),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: AspectRatio(
                    aspectRatio: 4 / 3,
                    child: CarouselSlider.builder(
                      itemCount: imageAsset.length,
                      options: CarouselOptions(
                        viewportFraction: 0.9,
                        enableInfiniteScroll: false,
                        enlargeCenterPage: false,
                        height: double.infinity,
                      ),
                      itemBuilder: (context, index, realIndex) {
                        return Container(
                          alignment: Alignment.center,
                          color: Colors.white,
                          child: Image.file(
                            File(imageAsset[index]),
                            fit: BoxFit.contain,
                            errorBuilder: (c, e, s) => Container(
                              color: const Color(0xFFF6F6F6),
                              alignment: Alignment.center,
                              child: const Icon(Icons.receipt_long,
                                  size: 48, color: Colors.grey),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),

              const SizedBox(height: 22),

              // Info rows container
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Column(
                  children: [
                    _infoRow(
                      icon: Icons.storefront_outlined,
                      text:
                      'Merchant: $merchant',
                    ),
                    const Divider(height: 1, thickness: 1, indent: 10, endIndent: 10, color: Color(0xFFECECEC)),
                    _infoRow(
                      icon: Icons.attach_money_outlined,
                      text: 'Amount: $amount',
                    ),
                    const Divider(height: 1, thickness: 1, indent: 10, endIndent: 10, color: Color(0xFFECECEC)),
                    _infoRow(
                      icon: Icons.calendar_today_outlined,
                      text: 'Date: $date',
                    ),
                    const Divider(height: 1, thickness: 1, indent: 10, endIndent: 10, color: Color(0xFFECECEC)),
                    // Category row with chevron
                    _infoRow(
                      icon: Icons.category_outlined,
                      text: 'Category: $category',
                      trailing: const Icon(Icons.keyboard_arrow_down, color: Color(0xFF9E9E9E)),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // Edit Details link
              GestureDetector(
                onTap: () {
                  // TODO: navigate to edit details page
                },
                child: const Text(
                  'Edit Details',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    decoration: TextDecoration.none,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Confirm & Save button
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: () {
                   Get.off(()=> ReceiptSavedScreen(merchant: merchant, date: date, amount: amount));
                    // TODO: save receipt
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                    elevation: 2,
                  ),
                  child: const Text(
                    'Confirm & Save',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 28),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoRow({
    required IconData icon,
    required String text,
    Widget? trailing,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: const Color(0xFFF6F6F6),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 20, color: const Color(0xFF616161)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 15,
                color: Color(0xFF212121),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}
