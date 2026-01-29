import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/screen_tracker.dart' as st;

import 'package:google_mlkit_document_scanner/google_mlkit_document_scanner.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:receipt_sync/controllers/home_controller.dart';
import 'package:receipt_sync/screens/bottomNavBar/history/receipt_details.dart';
import 'package:receipt_sync/utils/assets.dart';
import 'package:receipt_sync/utils/global.dart';

import '../../../models/repsonse/scan_receipt_data_responseModel.dart';
import '../../scanner_pages/extacting_data_from_image_screen.dart';
import '../home/home_screen.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  // start with empty list — will be populated from API
  HomeController _homeController = Get.put(HomeController());

  DateTime? from;

  DateTime? to;

  String? category;
  int page = 1;
  bool loading = false;
  ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    st.ScreenTracker.start(Get.currentRoute);
    super.initState();
    getData();
    _homeController.fetchCategories();
    _scrollController.addListener(() {
      if (loading || _homeController.historyDataEnd) return;
      if (_scrollController.position.pixels == _scrollController.position.maxScrollExtent) {
        page += 1;
        getData();
      }
    });
  }

  getData() async {
    if (_homeController.scannedReceipts.isEmpty)
      setState(() {
        loading = true;
      });
    await _homeController.fetchHistory(category: category, from: from, to: to, page: page);
    if (mounted)
      setState(() {
        loading = false;
      });
  }

  Future<void> _onRefresh() async {
    await _homeController.fetchHistory(category: category, from: from, to: to, page: page);
    setState(() {});
  }

  @override
  void dispose() {
    st.ScreenTracker.stop(Get.currentRoute);
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Color titleColor = Colors.black87;
    return Scaffold(
      backgroundColor: const Color(0xFFF6F5FA),
      body: SafeArea(
        child: Column(
          children: [
            // Top bar: title + filter icon
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 18),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Receipt History',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: titleColor, letterSpacing: -0.6),
                    ),
                  ),

                  InkWell(
                    onTap: () async {
                      final result = await showFilterBottomSheet(context: context, initialFrom: from, initialTo: to, initialCategory: category, categories: _homeController.categories);

                      if (result != null) {
                        final DateTime? from = result['from'] as DateTime?;
                        final DateTime? to = result['to'] as DateTime?;
                        final String? category = result['category'] as String?;
                        // Apply the filters to your list / update state / call API
                       if(kDebugMode)  print('Applied filter from=\$from to=\$to category=\$category');
                        this.from = from;
                        this.to = to;
                        this.category = category;
                        await _homeController.fetchHistory(category: category, from: from, to: to, page: page);
                        setState(() {});
                      } else {
                       if(kDebugMode)  print('Filter cancelled or reset');
                      }
                    },
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.rectangle,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2))],
                      ),
                      child: const Icon(Icons.tune, size: 20, color: Colors.black54),
                    ),
                  ),
                ],
              ),
            ),

            // list
            Expanded(
              child: RefreshIndicator(
                onRefresh: _onRefresh,
                child: loading
                    ? ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        children: const [
                          SizedBox(height: 50),
                          Center(child: CircularProgressIndicator()),
                        ],
                      )
                    : _homeController.scannedReceipts.isEmpty && category == null && from == null && to == null
                    ? EmptyHistoryPage()
                    : _homeController.scannedReceipts.isEmpty
                    ? ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        children: const [
                          SizedBox(height: 50),
                          Center(child: Text("No history")),
                        ],
                      )
                    : ListView.separated(
                        controller: _scrollController,
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        itemCount: _homeController.scannedReceipts.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final item = _homeController.scannedReceipts[index];
                          return _ReceiptCard(
                            item: item,
                            onTap: () => Get.to(() => ReceiptDetailScreen(receipt: item, from: "detail"))!.then((value) => getData()),
                          );
                        },
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Shows a filter bottom sheet and returns a map:
  /// {'from': DateTime?, 'to': DateTime?, 'category': String?}
  Future<Map<String, dynamic>?> showFilterBottomSheet({required BuildContext context, DateTime? initialFrom, DateTime? initialTo, String? initialCategory, required List<String> categories}) {
    DateTime? from = initialFrom;
    DateTime? to = initialTo;
    String? category = initialCategory;
    return showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      isScrollControlled: true,
      isDismissible: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        // Use StatefulBuilder to manage local state inside the sheet
        return StatefulBuilder(
          builder: (context, setState) {
            final TextStyle labelStyle = const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF212121));
            final TextStyle valueStyle = const TextStyle(fontSize: 15, color: Color(0xFF424242));

            // Single range picker that sets both `from` and `to`.
            Future<void> pickRange(BuildContext ctx) async {
              final DateTime now = DateTime.now();
              final DateTimeRange? initialRange = DateTimeRange(start: from ?? now.subtract(Duration(days: 30)), end: to ?? now);

              final picked = await showDateRangePicker(context: ctx, initialDateRange: initialRange, firstDate: DateTime(2000), lastDate: DateTime.now());

              if (picked != null) {
                setState(() {
                  from = picked.start;
                  to = picked.end;
                });
              }
            }

            void reset() {
              setState(() {
                from = null;
                to = null;
                category = null;
              });
            }

            void apply() {
              // basic validation: if both set, ensure from <= to
              if (from != null && to != null && from!.isAfter(to!)) {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Start date must be before end date')));
                return;
              }
              Navigator.of(context).pop({'from': from, 'to': to, 'category': category});
            }

            String rangeLabel() {
              if (from == null && to == null) return 'Select from and to dates';
              if (from != null && to == null) return formatDate(from!);
              if (from == null && to != null) return formatDate(to!);
              // both non-null
              return '${formatDate(from!)} — ${formatDate(to!)}';
            }

            // sheet content
            return DraggableScrollableSheet(
              initialChildSize: 0.48,
              minChildSize: 0.30,
              maxChildSize: 0.9,
              expand: false,
              builder: (context, scrollController) => Container(
                padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
                ),
                child: SingleChildScrollView(
                  controller: scrollController,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // drag handle
                      Center(
                        child: Container(
                          width: 48,
                          height: 4,
                          decoration: BoxDecoration(color: const Color(0xFFE0E0E0), borderRadius: BorderRadius.circular(2)),
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Header row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Filters',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFF212121)),
                          ),
                          TextButton(
                            onPressed: reset,
                            child: const Text(
                              'Reset',
                              style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),

                      // Range selector row (single calendar)
                      Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () => pickRange(context),
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                                decoration: BoxDecoration(color: const Color(0xFFF4F6FA), borderRadius: BorderRadius.circular(16)),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "Date range",
                                      style: TextStyle(fontSize: 13, color: Color(0xFF9E9E9E), fontWeight: FontWeight.w500),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      rangeLabel(),
                                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFF212121)),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      // Category dropdown
                      Text('Category', style: labelStyle),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: const Color(0xFFECECEC)),
                          color: Colors.white,
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String?>(
                            isExpanded: true,
                            value: category,
                            hint: const Text('Select category', style: TextStyle(color: Color(0xFF9E9E9E))),
                            items: [
                              DropdownMenuItem<String?>(value: null, child: Text('All')),
                              ...categories.map((c) => DropdownMenuItem(value: c, child: Text(c))),
                            ],
                            onChanged: (v) => setState(() => category = v),
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Buttons
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => Navigator.of(context).pop(null),
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 14),
                                side: const BorderSide(color: Color(0xFFE0E0E0)),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              ),
                              child: const Text('Cancel', style: TextStyle(fontSize: 15, color: Color(0xFF616161))),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: apply,
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 14),
                                backgroundColor: AppColors.primary,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              ),
                              child: const Text('Apply', style: TextStyle(fontSize: 15, color: Colors.white)),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  String formatDate(DateTime d) => DateFormat("d MMM yyyy").format(d);
}

class _ReceiptCard extends StatelessWidget {
  final ScanData item;
  final void Function()? onTap;

  const _ReceiptCard({required this.item, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:
          onTap ??
          () {
            // Navigate to details using the item returned from the server
            Get.to(() => ReceiptDetailScreen(receipt: item, from: "detail"));
          },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: const [BoxShadow(color: Color(0x1A000000), offset: Offset(0, 6), blurRadius: 12)],
        ),
        child: Row(
          children: [
            // left thumbnail with subtle shadow
            Container(
              width: 56,
              height: 56,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(10)),
              child: const Icon(Icons.receipt, size: 32, color: Colors.white),
            ),

            const SizedBox(width: 12),

            // main text
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.merchantName ?? "",
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.black87),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    (item.currency == null || item.currency == "" ? currency : item.currency!.replaceAll(r"$", "\$")) + (item.totalAmount ?? 0).toString(),
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0DAA4A), // green amount
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(item.purchaseDate ?? "", style: const TextStyle(fontSize: 12, color: Colors.black45)),
                      if (item.category != null && item.category!.isNotEmpty)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(color: AppColors.primary.withAlpha(60), borderRadius: BorderRadius.circular(20)),
                          child: Row(
                            children: [
                              Text(
                                item.category ?? "",
                                style: const TextStyle(fontSize: 13, color: AppColors.primary, fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

final DocumentScanner _scanner = DocumentScanner(
  options: DocumentScannerOptions(mode: ScannerMode.base, isGalleryImport: true, documentFormat: DocumentFormat.jpeg, pageLimit: 5),
);

class EmptyHistoryPage extends StatelessWidget {
  const EmptyHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(AppAssets.historyImg, width: Get.width),
          SizedBox(height: 20),
          Text(
            "No Receipts Yet",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 8),
          Text(
            "Start scanning your receipts to see them here. All your expenses will be organized automatically.",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey.shade600, fontSize: 14, fontWeight: FontWeight.w500),
          ),
          SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () async {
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
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF23884E),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: Text(
                "Scan your First Receipt",
                style: TextStyle(fontSize: 16, color: Colors.white, fontFamily: myFontFamily, fontWeight: FontWeight.w500),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
