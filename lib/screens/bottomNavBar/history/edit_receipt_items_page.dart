import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:receipt_sync/screens/bottomNavBar/history/receipt_details.dart';
import 'package:receipt_sync/utils/global.dart';

import '../../../models/repsonse/scan_receipt_data_responseModel.dart';
import '../../../utils/screen_tracker.dart';

// EditItemsPage: styled to match provided screenshot UI
class EditItemsPage extends StatefulWidget {
  final List<Items> items;

  const EditItemsPage({Key? key, required this.items}) : super(key: key);

  @override
  State<EditItemsPage> createState() => _EditItemsPageState();
}

class _EditItemsPageState extends State<EditItemsPage> {
  late List<ItemRowController> rows;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    ScreenTracker.start(Get.currentRoute);
    super.initState();
    rows = widget.items.map((i) => ItemRowController.fromItem(i)).toList();
  }

  void _addEmptyItem() {
    setState(() {
      rows.add(
        ItemRowController(
          name: TextEditingController(),
          quantity: TextEditingController(text: '1'),
          price: TextEditingController(text: '0.00'),
        ),
      );
    });
  }

  void _removeRow(int index) {
    setState(() {
      rows[index].dispose();
      rows.removeAt(index);
    });
  }

  void _onSave() {
    if (!_formKey.currentState!.validate()) return;

    final updated = rows.map((r) => r.toItem()).toList();
    Navigator.of(context).pop(updated);
  }

  @override
  void dispose() {
    ScreenTracker.stop(Get.currentRoute);
    for (final r in rows) {
      r.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Edit Purchased Items',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500, fontSize: 18),
        ),
        centerTitle: false,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 6),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Modify the items scanned from your receipt. Tap any field to update it.',
                style: TextStyle(color: Colors.grey[600]),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              children: const [
                Expanded(
                  child: Text('Item Name', style: TextStyle(fontWeight: FontWeight.w600)),
                ),
                SizedBox(
                  width: 64,
                  child: Center(
                    child: Text('Quantity', style: TextStyle(fontWeight: FontWeight.w600)),
                  ),
                ),
                SizedBox(
                  width: 92,
                  child: Center(
                    child: Text('Price', style: TextStyle(fontWeight: FontWeight.w600)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: Form(
              key: _formKey,
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                itemCount: rows.length,
                itemBuilder: (_, idx) {
                  final r = rows[idx];
                  return Column(
                    children: [
                      _buildItemRow(r, idx),
                      if (idx == rows.length - 1) ...[
                        const SizedBox(height: 12),
                        TextButton(
                          onPressed: () {
                            _addEmptyItem();
                          },
                          child: Text('Add Another Item', style: TextStyle(color: Colors.green.shade700)),
                        ),
                      ],
                    ],
                  );
                },
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
            child: SizedBox(
              width: double.infinity,
              height: 40,
              child: ElevatedButton(
                onPressed: _onSave,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green, padding: EdgeInsets.zero),
                child: const Text('Save All Changes', style: TextStyle(fontSize: 16, color: Colors.white)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItemRow(ItemRowController r, int idx) {
    return Stack(
      children: [
        Card(
          // margin: const EdgeInsets.symmetric(vertical: 8),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          elevation: 6,
          shadowColor: Colors.black12,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 10),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
                  child: TextFormField(
                    controller: r.name,
                    decoration: const InputDecoration(isDense: true, border: InputBorder.none, hintText: 'Item name'),
                    style: const TextStyle(fontSize: 14),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter a name' : null,
                  ),
                ),
              ),
              SizedBox(
                width: 54,
                child: TextFormField(
                  controller: r.quantity,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14),
                  decoration: InputDecoration(
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(vertical: 5, horizontal: 6),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.grey.shade400),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.grey.shade400),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.grey.shade500),
                    ),
                  ),
                  keyboardType: TextInputType.number,
                  validator: (v) {
                    // if (v == null || v.trim().isEmpty) return '*required';
                    // final q = int.tryParse(v);
                    // if (q == null || q <= 0) return '1';
                    return null;
                  },
                ),
              ),
              SizedBox(width: 10),
              SizedBox(
                width: 80,
                child: TextFormField(
                  controller: r.price,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14),
                  decoration: InputDecoration(
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(vertical: 5, horizontal: 6),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.grey.shade400),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.grey.shade400),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.grey.shade500),
                    ),
                  ),
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  validator: (v) {
                    // if (v == null || v.trim().isEmpty) return '0.00';
                    // final p = double.tryParse(v);
                    // if (p == null || p < 0) return '0.00';
                    return null;
                  },
                ),
              ),
              SizedBox(width: 10),
            ],
          ),
        ),
        Positioned(
          top: -12,
          right: -12,
          child: IconButton(
            icon: Icon(Icons.cancel, color: Colors.red.shade600),
            tooltip: 'Remove item',
            onPressed: () => _removeRow(idx),
          ),
        ),
      ],
    );
  }
}

class ItemRowController {
  final TextEditingController name;
  final TextEditingController quantity;
  final TextEditingController price;

  ItemRowController({required this.name, required this.quantity, required this.price});

  factory ItemRowController.fromItem(Items i) => ItemRowController(
    name: TextEditingController(text: i.itemName),
    quantity: TextEditingController(text: i.quantity.toString()),
    price: TextEditingController(text: i.totalPrice?.toStringAsFixed(2)),
  );

  Items toItem() =>
      Items(itemName: name.text.trim(), quantity: int.tryParse(quantity.text) ?? 1, totalPrice: double.tryParse(price.text) ?? 0.0);

  void dispose() {
    name.dispose();
    quantity.dispose();
    price.dispose();
  }
}
