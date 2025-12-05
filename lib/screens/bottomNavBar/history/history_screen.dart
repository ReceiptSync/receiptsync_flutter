import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:receipt_sync/screens/bottomNavBar/history/receipt_details.dart';
import 'package:receipt_sync/utils/assets.dart';
import 'package:receipt_sync/utils/global.dart';

import '../../../models/repsonse/scan_receipt_data_responseModel.dart';
import '../../../network/api_clients.dart';
import '../../../network/api_constant.dart';
import '../../../utils/constants.dart';
import '../../../utils/shared_prefs.dart' show MySharedPref;


class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  // start with empty list — will be populated from API
  final List<ScanData> _items = [];
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _fetchHistory();
  }

  Future<void> _fetchHistory() async {
    if (!mounted) return;
    setState(() => _loading = true);

    try {
      int? userId = await MySharedPref.readIntValue(AppConstants.userId);
      String? token = await MySharedPref.readStringValue(AppConstants.accessToken);
      final param = {
        'user_id': userId,
      };

      final res = await ApiClients().requestPost(
        url: Uri.parse(urlGetReceipts), // replace with actual endpoint constant
        parameters: jsonEncode(param),
        context: Get.context!,
        showLoader: false,
        accessToken: token
      );

      if (res != null) {
        // expected: { status: 200, data: [ { ...receipt... }, ... ] }
        // adapt parsing if your API shape is different
        final status = res['status'];
        if (status == 200) {
          final data = res['data'];
          if (data is List) {
            _items.clear();
            for (var itemJson in data) {
              try {
                _items.add(ScanData.fromJson(itemJson));
              } catch (e) {
                // ignore malformed item but log
                // print('Failed to parse receipt item: $e');
              }
            }
            if (mounted) setState(() {});
          }
        } else {
          // show message
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(res['message']?.toString() ?? 'Failed to load receipts')),
            );
          }
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error fetching receipts: \$e')),
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _onRefresh() async {
    await _fetchHistory();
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
                      final categories = ['Groceries', 'Dining', 'Transport', 'Utilities', 'Other'];

                      final result = await showFilterBottomSheet(
                        context: context,
                        initialFrom: null,
                        initialTo: null,
                        initialCategory: null,
                        categories: categories,
                      );

                      if (result != null) {
                        final DateTime? from = result['from'] as DateTime?;
                        final DateTime? to = result['to'] as DateTime?;
                        final String? category = result['category'] as String?;
                        // Apply the filters to your list / update state / call API
                        print('Applied filter from=\$from to=\$to category=\$category');

                        // Example: if you want to request the server with filters, call API here
                        // For now we'll just re-fetch (you can extend this to pass filters to the API)
                        await _fetchHistory();
                      } else {
                        print('Filter cancelled or reset');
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
                  )
                ],
              ),
            ),

            // list
            Expanded(
              child: RefreshIndicator(
                onRefresh: _onRefresh,
                child: _loading
                    ? ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  children: const [
                    SizedBox(height: 50),
                    Center(child: CircularProgressIndicator()),
                  ],
                )
                    : ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  itemCount: _items.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final item = _items[index];
                    return _ReceiptCard(item: item);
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
  Future<Map<String, dynamic>?> showFilterBottomSheet({
    required BuildContext context,
    DateTime? initialFrom,
    DateTime? initialTo,
    String? initialCategory,
    required List<String> categories,
  }) {
    return showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      isScrollControlled: true,isDismissible: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        // Use StatefulBuilder to manage local state inside the sheet
        return StatefulBuilder(builder: (context, setState) {
          DateTime? from = initialFrom;
          DateTime? to = initialTo;
          String? category = initialCategory;

          final TextStyle labelStyle = const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF212121),
          );
          final TextStyle valueStyle = const TextStyle(
            fontSize: 15,
            color: Color(0xFF424242),
          );

          Future<void> pickDate(BuildContext ctx, bool isFrom) async {
            final DateTime initial = isFrom ? (from ?? DateTime.now()) : (to ?? DateTime.now());
            final DateTime firstDate = DateTime(2000);
            final DateTime lastDate = DateTime(2100);

            final picked = await showDatePicker(
              context: ctx,
              initialDate: initial,
              firstDate: firstDate,
              lastDate: lastDate,
            );
            if (picked != null) {
              setState(() {
                if (isFrom) {
                  from = picked;
                  // ensure 'to' is not earlier than 'from'
                  if (to != null && to!.isBefore(from!)) {
                    to = from;
                  }
                } else {
                  to = picked;
                  // ensure 'from' is not later than 'to'
                  if (from != null && from!.isAfter(to!)) {
                    from = to;
                  }
                }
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
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Start date must be before end date')),
              );
              return;
            }
            Navigator.of(context).pop({
              'from': from,
              'to': to,
              'category': category,
            });
          }

          // sheet content
          return DraggableScrollableSheet(
            initialChildSize: 0.48,
            minChildSize: 0.30,
            maxChildSize: 0.9,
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
                        decoration: BoxDecoration(
                          color: const Color(0xFFE0E0E0),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Header row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Filters',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF212121),
                          ),
                        ),
                        TextButton(
                          onPressed: reset,
                          child: const Text(
                            'Reset',
                            style: TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),

                    Row(
                      children: [
                        // ---------------- FROM ----------------
                        Expanded(
                          child: GestureDetector(
                            onTap: () => pickDate(context, true),   // your function
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF4F6FA),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "From",
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: Color(0xFF9E9E9E),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    from != null ? formatDate(from!) : "Select date",
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF212121),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 12),

                        // ---------------- TO ----------------
                        Expanded(
                          child: GestureDetector(
                            onTap: () => pickDate(context, false),  // your function
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF4F6FA),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "To",
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: Color(0xFF9E9E9E),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    to != null ? formatDate(to!) : "Select date",
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF212121),
                                    ),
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
                        child: DropdownButton<String>(
                          isExpanded: true,
                          value: category,
                          hint: const Text('Select category', style: TextStyle(color: Color(0xFF9E9E9E))),
                          items: [
                            const DropdownMenuItem<String>(value: null, child: Text('All')),
                            ...categories.map((c) => DropdownMenuItem(
                              value: c,
                              child: Text(c),
                            )),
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
                            child: const Text(
                              'Cancel',
                              style: TextStyle(fontSize: 15, color: Color(0xFF616161)),
                            ),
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
        });
      },
    );
  }

  String formatDate(DateTime d) => DateFormat("d MMM yyyy").format(d);

}

class _ReceiptCard extends StatelessWidget {
  final ScanData item;

  const _ReceiptCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // Navigate to details using the item returned from the server
        Get.to(
              () => ReceiptDetailScreen(
            receipt: item,
            from: "detail",
          ),
        );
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
              decoration: BoxDecoration(color: const Color(0xFFA4A4A4), borderRadius: BorderRadius.circular(10)),
              child: const Icon(Icons.receipt, size: 32, color: Colors.white),
            ),

            const SizedBox(width: 12),

            // main text
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.merchantName??"",
                    style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: Colors.black87),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    (item.totalAmount??0).toString(),
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0DAA4A), // green amount
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(item.purchaseDate??"", style: const TextStyle(fontSize: 12, color: Colors.black45)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(color: AppColors.primary.withAlpha(60), borderRadius: BorderRadius.circular(20)),
                        child: Row(
                          children: [
                            Text(
                              item.category??"",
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
