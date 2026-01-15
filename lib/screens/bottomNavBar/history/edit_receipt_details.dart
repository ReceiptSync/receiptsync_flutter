import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:receipt_sync/models/repsonse/scan_receipt_data_responseModel.dart';

import '../../../utils/screen_tracker.dart';



/// Edit form screen for the transaction card.
class EditTransactionScreen extends StatefulWidget {
  final ScanData initial;

  const EditTransactionScreen({Key? key, required this.initial})
      : super(key: key);

  @override
  State<EditTransactionScreen> createState() => _EditTransactionScreenState();
}

class _EditTransactionScreenState extends State<EditTransactionScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _merchantController;
  late TextEditingController _amountController;
  late TextEditingController _categoryController;
  late TextEditingController _paymentMethodController;

  late String _category;
  late String _paymentMethod;
  late DateTime _date;

  final List<String> _categories = [
    'Groceries',
    'Dining',
    'Transport',
    'Utilities',
    'Entertainment',
    'Other'
  ];

  final List<String> _paymentMethods = [
    'Cash',
    'Credit Card',
    'Debit Card',
    'Mobile Pay',
    'Other'
  ];

  @override
  void initState() {
    ScreenTracker.start(Get.currentRoute);
    super.initState();
    _merchantController = TextEditingController(text: widget.initial.merchantName);
    _categoryController = TextEditingController(text: widget.initial.category);
    _paymentMethodController = TextEditingController(text: widget.initial.paymentMethod);

    _amountController =
        TextEditingController(text: widget.initial.totalAmount?.toStringAsFixed(2));
    _category = widget.initial.category??"";
    _paymentMethod = widget.initial.paymentMethod??"";
    var splitted = widget.initial.purchaseDate?.split("-")??[];
    _date = splitted.length == 3
        ? DateTime(
            int.tryParse(splitted[0]) ?? DateTime.now().year,
            int.tryParse(splitted[1]) ?? DateTime.now().month,
            int.tryParse(splitted[2]) ?? DateTime.now().day,
          )
        : DateTime.now();
  }

  @override
  void dispose() {
    ScreenTracker.stop(Get.currentRoute);
    _merchantController.dispose();
    _amountController.dispose();
    _categoryController.dispose();
    _paymentMethodController.dispose();

    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      builder: (ctx, child) {
        // keep default look; you can customize if desired
        return child ?? const SizedBox.shrink();
      },
    );
    if (picked != null) {
      setState(() => _date = picked);
    }
  }

  void _onSave() {
    if (!_formKey.currentState!.validate()) return;

    final parsedAmount = double.tryParse(_amountController.text.replaceAll(',', ''));
    if (parsedAmount == null) {
      // fallback guard
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid amount')),
      );
      return;
    }

    widget.initial.merchantName = _merchantController.text.trim();
    widget.initial.totalAmount = parsedAmount;
    widget.initial.category = _categoryController.text.trim();
    widget.initial.paymentMethod = _paymentMethodController.text.trim();
    widget.initial.purchaseDate = DateFormat('yyyy-MM-dd').format(_date);

    // return data to caller
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    // explicit text styles
    const titleStyle = TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      color: Color(0xFF212121),
    );
    const subtitleStyle = TextStyle(
      fontSize: 14,
      color: Color(0xFF616161),
    );
    const sectionPadding = EdgeInsets.symmetric(horizontal: 16, vertical: 12);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Color(0xFF616161)),
          onPressed: () => Navigator.maybePop(context),
        ),
        title: const Text(
          'Edit Details',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFF212121)),
        ),
        centerTitle: true,
      ),
      // use SafeArea + Stack to pin Save button to bottom
      body: SafeArea(
        child: Stack(
          children: [
            // form content
            SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 100),
              child: Column(
                children: [
                  const SizedBox(height: 12),

                  // --- Card preview (optional) ---
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFEDEDED)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.03),
                            blurRadius: 10,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          children: [
                            // Merchant row
                            Row(
                              children: [
                                Container(
                                  width: 36,
                                  height: 36,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF6F6F6),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Icon(Icons.store, color: Color(0xFF616161)),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    widget.initial.merchantName??"",
                                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                                  ),
                                ),
                                Text(
                                  NumberFormat.simpleCurrency().format(widget.initial.totalAmount??"0.0"),
                                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                const Icon(Icons.calendar_today_outlined, color: Color(0xFF9E9E9E)),
                                const SizedBox(width: 8),
                                Text(DateFormat.yMMMd().format(_date),
                                    style: const TextStyle(color: Color(0xFF9E9E9E))),
                                const Spacer(),
                                const Icon(Icons.category_outlined, color: Color(0xFF9E9E9E)),
                                const SizedBox(width: 8),
                                Text(widget.initial.category??"", style: const TextStyle(color: Color(0xFF9E9E9E))),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // --- Editable form ---
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        // Merchant
                        Padding(
                          padding: sectionPadding,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Merchant', style: titleStyle),
                              const SizedBox(height: 8),
                              TextFormField(
                                controller: _merchantController,
                                decoration: InputDecoration(
                                  hintText: 'Merchant name',
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFE0E0E0))),
                                  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFECECEC))),
                                ),
                                validator: (v) => (v?.trim().isEmpty ?? true) ? 'Enter merchant' : null,
                                textInputAction: TextInputAction.next,
                              ),
                            ],
                          ),
                        ),

                        // Amount
                        Padding(
                          padding: sectionPadding,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Amount', style: titleStyle),
                              const SizedBox(height: 8),
                              TextFormField(
                                controller: _amountController,
                                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                decoration: InputDecoration(
                                  prefixText: '\$ ',
                                  hintText: '0.00',
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                                  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFECECEC))),
                                ),
                                validator: (v) {
                                  if (v == null || v.trim().isEmpty) return 'Enter amount';
                                  if (double.tryParse(v.replaceAll(',', '')) == null) return 'Invalid number';
                                  return null;
                                },
                                textInputAction: TextInputAction.next,
                              ),
                            ],
                          ),
                        ),

                        // ------------------ Category ------------------
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Category',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF212121),
                                ),
                              ),
                              const SizedBox(height: 8),
                              TextFormField(
                                controller: _categoryController,
                                decoration: InputDecoration(
                                  hintText: 'Enter category',
                                  contentPadding:
                                  const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: const BorderSide(color: Color(0xFFECECEC)),
                                  ),
                                ),
                                // validator: (v) =>
                                // (v == null || v.trim().isEmpty) ? 'Enter category' : null,
                                textInputAction: TextInputAction.next,
                              ),
                            ],
                          ),
                        ),

// ------------------ Payment Method ------------------
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Payment Method',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF212121),
                                ),
                              ),
                              const SizedBox(height: 8),
                              TextFormField(
                                controller: _paymentMethodController,
                                decoration: InputDecoration(
                                  hintText: 'Enter payment method',
                                  contentPadding:
                                  const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: const BorderSide(color: Color(0xFFECECEC)),
                                  ),
                                ),
                                validator: (v) =>
                                (v == null || v.trim().isEmpty) ? 'Enter payment method' : null,
                                textInputAction: TextInputAction.next,
                              ),
                            ],
                          ),
                        ),


                        // Date
                        Padding(
                          padding: sectionPadding,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Date', style: titleStyle),
                              const SizedBox(height: 8),
                              GestureDetector(
                                onTap: _pickDate,
                                child: Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(color: const Color(0xFFECECEC)),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.calendar_today_outlined, color: Color(0xFF9E9E9E)),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          DateFormat.yMMMd().format(_date),
                                          style: const TextStyle(fontSize: 15),
                                        ),
                                      ),
                                      const Icon(Icons.chevron_right, color: Color(0xFF9E9E9E)),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 120),
                ],
              ),
            ),

            // Save button pinned to bottom
            Positioned(
              left: 16,
              right: 16,
              bottom: 18,
              child: SizedBox(
                height: 40,
                child: ElevatedButton(
                  onPressed: _onSave,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF39B54A), // green
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                    elevation: 4,
                  ),
                  child: const Text(
                    'Save',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
