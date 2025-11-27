import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:receipt_sync/screens/bottomNavBar/history/receipt_details.dart';
import 'package:receipt_sync/utils/assets.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  // sample receipt data
  final List<_ReceiptItem> _items = [
    _ReceiptItem(store: 'Starbucks', amount: '\$12.50', dateText: 'Today, 10:30 AM', category: 'Dining'),
    _ReceiptItem(store: 'Amazon', amount: '\$45.99', dateText: 'Yesterday', category: 'Shopping'),
    _ReceiptItem(store: 'Whole Foods Market', amount: '\$89.75', dateText: 'Oct 25, 2023', category: 'Groceries'),
    _ReceiptItem(store: 'Amazon', amount: '\$45.99', dateText: 'Oct 25, 2023', category: 'Shopping'),
    _ReceiptItem(store: 'Whole Foods Market', amount: '\$89.75', dateText: 'Oct 25, 2023', category: 'Groceries'),
  ];

  Future<void> _onRefresh() async {
    // simulate refresh
    await Future.delayed(const Duration(milliseconds: 700));
    // you could fetch new data here
    if (!mounted) return;
    setState(() {
      // optionally change data / reorder etc.
    });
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
                    onTap: () {
                      // open filter sheet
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
                child: ListView.separated(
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
}

class _ReceiptItem {
  final String store;
  final String amount;
  final String dateText;
  final String category;

  _ReceiptItem({required this.store, required this.amount, required this.dateText, required this.category});
}

class _ReceiptCard extends StatelessWidget {
  final _ReceiptItem item;

  const _ReceiptCard({required this.item});

  Color _chipColor(String category) {
    switch (category.toLowerCase()) {
      case 'dining':
        return const Color(0xFF7E57C2); // purple
      case 'shopping':
        return const Color(0xFF2196F3); // blue
      case 'groceries':
        return const Color(0xFF43A047); // green
      default:
        return Colors.grey;
    }
  }

  IconData _categoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'dining':
        return Icons.local_cafe;
      case 'shopping':
        return Icons.shopping_cart;
      case 'groceries':
        return Icons.eco;
      default:
        return Icons.label;
    }
  }

  @override
  Widget build(BuildContext context) {
    final chipColor = _chipColor(item.category);
    return InkWell(
      onTap: () {
        Get.to(
          () => ReceiptDetailScreen(
            receipt: ReceiptDetail(
              merchant: 'Costco Wholesale',
              amount: '\$45.23',
              category: 'Groceries',
              paymentMethod: 'Cash',
              date: 'Nov 23, 2025',
              items: 'Kirkland Paper Towels - \$18.99\nOrganic Eggs - \$6.49\nMilk - \$3.75',
              imageAsset: AppAssets.imageImg, // or a network url
            ),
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
                    item.store,
                    style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: Colors.black87),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.amount,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0DAA4A), // green amount
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(item.dateText, style: const TextStyle(fontSize: 12, color: Colors.black45)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(color: chipColor, borderRadius: BorderRadius.circular(20)),
                        child: Row(
                          children: [
                            Icon(_categoryIcon(item.category), size: 16, color: Colors.white),
                            const SizedBox(width: 3),
                            Text(
                              item.category,
                              style: const TextStyle(fontSize: 13, color: Colors.white, fontWeight: FontWeight.w500),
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
