import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:receipt_sync/utils/global.dart';

import '../../../utils/screen_tracker.dart';

class SpreadsheetItem {
  final String id;
  final String name;
  final DateTime date;

  SpreadsheetItem({required this.id, required this.name, required this.date});
}

class SelectSpreadsheetScreen extends StatefulWidget {
  const SelectSpreadsheetScreen({super.key});

  @override
  State<SelectSpreadsheetScreen> createState() => _SelectSpreadsheetScreenState();
}

class _SelectSpreadsheetScreenState extends State<SelectSpreadsheetScreen> {
  final TextEditingController _searchCtrl = TextEditingController();
  final List<SpreadsheetItem> _allSheets = List.generate(
    8,
        (i) => SpreadsheetItem(
      id: 'sheet_$i',
      name: 'Project Budget Q${(i % 3) + 1}',
      date: DateTime(2023, 10, 26).add(Duration(days: i)),
    ),
  );

  List<SpreadsheetItem> _filtered = [];
  String? _selectedId;

  @override
  void initState() {
    ScreenTracker.start(Get.currentRoute);
    super.initState();
    _filtered = List.of(_allSheets);
    _searchCtrl.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    final q = _searchCtrl.text.trim().toLowerCase();
    setState(() {
      if (q.isEmpty) {
        _filtered = List.of(_allSheets);
      } else {
        _filtered = _allSheets.where((s) => s.name.toLowerCase().contains(q)).toList();
      }
    });
  }

  @override
  void dispose() {
    ScreenTracker.stop(Get.currentRoute);
    _searchCtrl.removeListener(_onSearchChanged);
    _searchCtrl.dispose();
    super.dispose();
  }

  void _createNewSpreadsheet() {
    final newItem = SpreadsheetItem(
      id: 'sheet_${DateTime.now().millisecondsSinceEpoch}',
      name: 'New Spreadsheet ${_allSheets.length + 1}',
      date: DateTime.now(),
    );
    setState(() {
      _allSheets.insert(0, newItem);
      _filtered = List.of(_allSheets);
      _selectedId = newItem.id;
    });
    // optionally navigate into creating flow or open editor
  }

  void _onContinue() {
    if (_selectedId == null) return;
    final chosen = _allSheets.firstWhere((s) => s.id == _selectedId);
    // return chosen or navigate onward
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Selected: ${chosen.name}')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final purple = const Color(0xFF6D2DAA);
    final bg = const Color(0xFFF7F6FA);

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: bg,
        title: Text(
          'Select Spreadsheet',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500,fontSize: 18),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Search field
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0),
              child: TextField(
                controller: _searchCtrl,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  prefixIcon: const Icon(Icons.search),
                  hintText: 'Search spreadsheets',
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Create new spreadsheet card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0),
              child: GestureDetector(
                onTap: _createNewSpreadsheet,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: const [BoxShadow(color: Color(0x0A000000), blurRadius: 8, offset: Offset(0,4))],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: purple.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(Icons.add, color: purple),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'Create New Spreadsheet',
                        style: TextStyle(color: purple, fontWeight: FontWeight.w700, fontSize: 15),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // List
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6.0),
                child: ListView.separated(
                  padding: const EdgeInsets.only(bottom: 120, top: 6),
                  itemCount: _filtered.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 6),
                  itemBuilder: (context, index) {
                    final item = _filtered[index];
                    final selected = item.id == _selectedId;
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12.0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: ListTile(
                          dense: true,
                          onTap: () => setState(() => _selectedId = item.id),
                          leading: _sheetIcon(),
                          horizontalTitleGap: 5,
                          title: Text(item.name, style: const TextStyle(fontWeight: FontWeight.w500,fontSize: 15)),
                          subtitle: Text(DateFormat.yMMMd().format(item.date)),
                          trailing: Radio<String>(
                            value: item.id,
                            groupValue: _selectedId,
                            onChanged: (v) => setState(() => _selectedId = v),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),

      // sticky continue button
      bottomSheet: Container(
        color: bg,
        padding: const EdgeInsets.fromLTRB(18, 10, 18, 18),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 52,
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _selectedId == null ? null : _onContinue,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6D2DAA),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: const Text('Continue', style: TextStyle(fontSize: 16,color: Colors.white, fontFamily: myFontFamily, fontWeight: FontWeight.w500)),
            ),
          ),
        ),
      ),
    );
  }

  Widget _sheetIcon() {
    // simple Google Sheets-like icon
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        // color: const Color(0xFFE8F5E9), // light green
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Center(
        child: Icon(FontAwesomeIcons.solidFileExcel, color: Color(0xFF2E7D32), size: 30),
      ),
    );
  }
}
