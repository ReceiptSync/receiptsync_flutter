import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:receipt_sync/screens/auth/login_screen.dart';
import 'package:receipt_sync/utils/global.dart';

import '../../scanner_pages/receipt_saved_screen.dart';
import 'edit_receipt_details.dart';
import 'edit_receipt_items_page.dart';
import 'export_to_sheet.dart';

// Simple Item model (name, quantity, price)

// Updated ReceiptDetail uses a list of Item rather than a single string
class ReceiptDetail {
  final String merchant;
  final String amount;
  final String category;
  final String paymentMethod;
  final String date;
  List<Item> items;
  final String imageAsset;

  ReceiptDetail({
    required this.merchant,
    required this.amount,
    required this.category,
    required this.paymentMethod,
    required this.date,
    required this.items,
    required this.imageAsset,
  });
}

class Item {
  String name;
  int quantity;
  double price;

  Item({required this.name, required this.quantity, required this.price});

  Item.copy(Item other) : name = other.name, quantity = other.quantity, price = other.price;

  @override
  String toString() => '$name - x$quantity - \$${price.toStringAsFixed(2)}';
}

class ReceiptDetailScreen extends StatefulWidget {
  ReceiptDetail receipt;
  final String from;

  ReceiptDetailScreen({super.key, required this.receipt, required this.from});

  @override
  State<ReceiptDetailScreen> createState() => _ReceiptDetailScreenState();
}

class _ReceiptDetailScreenState extends State<ReceiptDetailScreen> {
  Future<void> _openEditItems() async {
    // push EditItemsPage and wait for returned updated list
    final result = await Navigator.of(
      context,
    ).push<List<Item>>(MaterialPageRoute(builder: (_) => EditItemsPage(items: widget.receipt.items.map((i) => Item.copy(i)).toList())));

    if (result != null) {
      setState(() {
        widget.receipt.items = result;
      });
      // TODO: persist changes to your ReceiptDetail or backend if needed
    }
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

                  // edit
                  const SizedBox(width: 5),
                  // delete
                  InkWell(
                    onTap: () {
                      // delete action
                    },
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
                        itemCount: 3,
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
                              Card(
                                elevation: 3,
                                clipBehavior: Clip.antiAlias,
                                child: Padding(
                                  padding: const EdgeInsets.all(1.0),
                                  child: Image.asset(widget.receipt.imageAsset, fit: BoxFit.contain, height: Get.height * 0.25),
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
                        InkWell(
                          onTap: () async {
                            final original = TransactionData(
                              merchant: 'Costco Wholesale',
                              amount: 45.23,
                              category: 'Groceries',
                              paymentMethod: 'Cash',
                              date: DateTime(2025, 11, 23),
                            );

                            final updated = await Navigator.of(
                              context,
                            ).push<TransactionData>(MaterialPageRoute(builder: (_) => EditTransactionScreen(initial: original)));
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
                          _detailRow(label: 'Merchant', value: widget.receipt.merchant, leadingIcon: Icon(Icons.logo_dev, size: 25)),
                          _divider(),
                          _detailRow(
                            label: 'Amount',
                            value: widget.receipt.amount,
                            valueStyle: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          _divider(),
                          _detailRow(label: 'Category', value: widget.receipt.category, leadingIcon: Icon(Icons.shopping_cart, size: 25)),
                          _divider(),
                          _detailRow(label: 'Payment Method', value: widget.receipt.paymentMethod),
                          _divider(),
                          _detailRow(label: 'Date', value: widget.receipt.date),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    // Items Purchased
                    Row(
                      children: [
                        const Text('Items Purchased', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                        Spacer(),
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
                            widget.receipt.items.length,
                            (index) =>
                                Text(widget.receipt.items[index].toString(), style: const TextStyle(fontSize: 14, color: Colors.black87)),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    if (widget.from == 'detail')
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            Get.to(() => LoginScreen(from: 'scan'))!.then((_) {
                              Get.off(
                                () => ReceiptSavedScreen(
                                  merchant: widget.receipt.merchant,
                                  date: widget.receipt.date,
                                  amount: widget.receipt.amount,
                                ),
                              );
                            });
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

                    Center(
                      child: TextButton(
                        onPressed: () {
                          // open google sheets
                        },
                        child: const Text(
                          'View in Google Sheets',
                          style: TextStyle(color: Color(0xFF6D2DAA), fontWeight: FontWeight.w500),
                        ),
                      ),
                    ),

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
