// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:intl/intl.dart';
// import 'package:receipt_sync/utils/global.dart';
// import 'package:syncfusion_flutter_charts/charts.dart';
//
// class InsightScreen extends StatefulWidget {
//   const InsightScreen({super.key});
//
//   @override
//   State<InsightScreen> createState() => _InsightScreenState();
// }
//
// class _InsightScreenState extends State<InsightScreen> {
//   int _bottomIndex = 2;
//
//   final Color purple = AppColors.primary;
//   String formatDate(DateTime d) => DateFormat("d MMM yyyy").format(d);
//   // DateTime selectedMonthYear = DateTime.now();
//   int? selectedMonthIndex;
//   int? selectedYear;
//
//
//   final List<String> months = const [
//     'January',
//     'February',
//     'March',
//     'April',
//     'May',
//     'June',
//     'July',
//     'August',
//     'September',
//     'October',
//     'November',
//     'December',
//   ];
//
//
// // Generate a year list. You can adjust range as needed.
//   List<int> get years {
//     final now = DateTime.now();
//     final end = now.year - 10;
//     final start = now.year;
//     return List<int>.generate(start - end + 1, (i) => start - i);
//   }
//
//
//   String monthLabel() => selectedMonthIndex != null ? months[selectedMonthIndex!] : 'Select month';
//   String yearLabel() => selectedYear != null ? selectedYear!.toString() : 'Select year';
//   DateTime? from;
//   DateTime? to;
//   // Sample category data (replace with your real data)
//   final List<_CategoryData> _categories = [
//     _CategoryData('Food', 38, Colors.orange),
//     _CategoryData('General', 19, const Color(0xFF7E57C2)),
//     _CategoryData('Transport', 17, const Color(0xFF8BC34A)),
//     _CategoryData('Entertainment', 14, const Color(0xFFFFC928)),
//     _CategoryData('Utilities', 12, Colors.blue),
//   ];
//
//   // Monthly data (replace with real amounts)
//   final List<_MonthlyData> _months = [
//     _MonthlyData('JAN', 280, Colors.purple),
//     _MonthlyData('FEB', 350, Colors.orange),
//     _MonthlyData('MAR', 420, const Color(0xFF8BC34A)),
//     _MonthlyData('APR', 310, const Color(0xFFFFC928)),
//     _MonthlyData('MAY', 440.50, Colors.purple),
//   ];
//
//   double get total => _months.fold(0.0, (sum, e) => sum + e.amount);
//
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final bg = const Color(0xFFF6F4FA);
//
//     return Scaffold(
//       backgroundColor: bg,
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
//           child: Column(
//             children: [
//               _buildHeader(),
//               const SizedBox(height: 8),
//               _buildFilters(),
//               const SizedBox(height: 18),
//               Expanded(
//                 child: SingleChildScrollView(
//                   child: Column(
//                     children: [
//                       _buildSummaryCards(),
//
//                       const SizedBox(height: 10),
//                       Text(
//                         '\$${total.toStringAsFixed(2)}',
//                         style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: purple),
//                       ),
//
//                       const SizedBox(height: 12),
//                       _buildDonutChartCard(),
//                       const SizedBox(height: 16),
//                       _buildBarChartCard(),
//                       const SizedBox(height: 32),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//   Widget _buildFilters() {
//     return Row(
//       children: [
// // ---------------- MONTH (replaces "From") ----------------
//         Expanded(
//           child: PopupMenuButton<int>(
//             position: PopupMenuPosition.under,
//             onSelected: (index) => setState(() => selectedMonthIndex = index),
//             itemBuilder: (context) => List<PopupMenuEntry<int>>.generate(
//               months.length,
//                   (i) => PopupMenuItem<int>(
//                 value: i,
//                 child: Text(months[i]),
//               ),
//             ),
//             child: Container(
//               padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(16),
//                 boxShadow: [
//                   BoxShadow(color: Colors.grey.shade300, blurRadius: 5, offset: const Offset(0, 6)),
//                 ],
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     "Month",
//                     style: TextStyle(
//                       fontSize: 13,
//                       color: Color(0xFF9E9E9E),
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     monthLabel(),
//                     style: const TextStyle(
//                       fontSize: 15,
//                       fontWeight: FontWeight.w600,
//                       color: Color(0xFF212121),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//
//
//         const SizedBox(width: 12),
//
//
// // ---------------- YEAR (replaces "To") ----------------
//         Expanded(
//           child: PopupMenuButton<int>(
//             onSelected: (year) => setState(() => selectedYear = year),
//             position: PopupMenuPosition.under,
//
//             itemBuilder: (context) => years
//                 .map(
//                   (y) => PopupMenuItem<int>(
//                 value: y,
//                 child: Text(y.toString()),
//               ),
//             )
//                 .toList(),
//             child: Container(
//               padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(12),
//                 boxShadow: [
//                   BoxShadow(color: Colors.grey.shade300, blurRadius: 5, offset: const Offset(0, 6)),
//                 ],
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     "Year",
//                     style: TextStyle(
//                       fontSize: 13,
//                       color: Color(0xFF9E9E9E),
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     yearLabel(),
//                     style: const TextStyle(
//                       fontSize: 15,
//                       fontWeight: FontWeight.w600,
//                       color: Color(0xFF212121),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
//
//
//
//   Future<void> pickDate(BuildContext ctx, bool isFrom) async {
//     final DateTime initial = isFrom ? (from ?? DateTime.now()) : (to ?? DateTime.now());
//     final DateTime firstDate = DateTime(2000);
//     final DateTime lastDate = DateTime(2100);
//
//     final picked = await showDatePicker(
//       context: ctx,
//       initialDate: initial,
//       firstDate: firstDate,
//       lastDate: lastDate,
//     );
//     if (picked != null) {
//       setState(() {
//         if (isFrom) {
//           from = picked;
//           // ensure 'to' is not earlier than 'from'
//           if (to != null && to!.isBefore(from!)) {
//             to = from;
//           }
//         } else {
//           to = picked;
//           // ensure 'from' is not later than 'to'
//           if (from != null && from!.isAfter(to!)) {
//             from = to;
//           }
//         }
//       });
//     }
//   }
//
//   // -----------------------------------------------------------
//   // UI SECTIONS
//   // -----------------------------------------------------------
//
//   Widget _buildHeader() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 5),
//       child: Row(
//         children: [
//           Expanded(
//             child: Text(
//               'Expense Analysis',
//               style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildSummaryCards() {
//     return Row(
//       children: [
//         Expanded(child: _infoSmallCard(Icons.receipt_long, "Total Receipts", "6")),
//         const SizedBox(width: 12),
//         Expanded(child: _infoSmallCard(Icons.category, "Categories", "5")),
//       ],
//     );
//   }
//
//   Widget _infoSmallCard(IconData icon, String label, String value) {
//     return Container(
//       padding: const EdgeInsets.all(10),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 5, offset: Offset(0, 6))],
//       ),
//       child: Row(
//         children: [
//           Icon(icon, color: purple, size: 40),
//           const SizedBox(width: 7),
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(label, style: const TextStyle(fontSize: 14, color: Colors.black)),
//               const SizedBox(height: 2),
//               Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   // -----------------------------------------------------------
//   // Syncfusion Donut Chart
//   // -----------------------------------------------------------
//
//   Widget _buildDonutChartCard() {
//     return _chartCard(
//       title: "Spending by Category",
//       child: Column(
//         children: [
//           SizedBox(
//             height: Get.height * 0.22,
//             child: SfCircularChart(
//               margin: EdgeInsets.zero,
//               borderWidth: 0,
//               legend: const Legend(isVisible: false),
//               series: <DoughnutSeries<_CategoryData, String>>[
//                 DoughnutSeries<_CategoryData, String>(
//                   dataSource: _categories,
//                   xValueMapper: (data, _) => data.name,
//                   yValueMapper: (data, _) => data.percent,
//                   pointColorMapper: (data, _) => data.color,
//                   innerRadius: '50%',
//                   dataLabelMapper: (data, _) => '${data.percent}%',
//                   dataLabelSettings: const DataLabelSettings(isVisible: true),
//                 ),
//               ],
//             ),
//           ),
//           Wrap(
//             spacing: 10,
//             runSpacing: 5,
//             children: _categories
//                 .map(
//                   (c) => Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Container(
//                         width: 12,
//                         height: 12,
//                         decoration: BoxDecoration(color: c.color, shape: BoxShape.circle),
//                       ),
//                       const SizedBox(width: 6),
//                       Text(c.name, style: TextStyle(fontSize: 12)),
//                     ],
//                   ),
//                 )
//                 .toList(),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // -----------------------------------------------------------
//   // Syncfusion Bar Chart
//   // -----------------------------------------------------------
//
//   Widget _buildBarChartCard() {
//     return _chartCard(
//       title: "Monthly Spending",
//       child: SizedBox(
//         height: Get.height * 0.21,
//         child: SfCartesianChart(
//           margin: EdgeInsets.only(top: 5),
//           primaryXAxis: CategoryAxis(labelStyle: const TextStyle(fontWeight: FontWeight.bold)),
//           primaryYAxis: NumericAxis(isVisible: false),
//
//           plotAreaBorderWidth: 0,
//
//           series: <CartesianSeries>[
//             ColumnSeries<_MonthlyData, String>(
//               isTrackVisible: false,
//               dataSource: _months,
//               xValueMapper: (data, _) => data.label,
//               yValueMapper: (data, _) => data.amount,
//               pointColorMapper: (data, _) => data.color,
//               dataLabelSettings: const DataLabelSettings(isVisible: true),
//               borderRadius: BorderRadius.all(Radius.circular(10)),
//               spacing: 0.0,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // -----------------------------------------------------------
//   // Shared Card UI
//   // -----------------------------------------------------------
//
//   Widget _chartCard({required String title, required Widget child}) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(14),
//         boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 5, offset: Offset(0, 6))],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
//           child,
//         ],
//       ),
//     );
//   }
// }
//
// class _CategoryData {
//   final String name;
//   final int percent;
//   final Color color;
//   _CategoryData(this.name, this.percent, this.color);
// }
//
// class _MonthlyData {
//   final String label;
//   final double amount;
//   final Color color;
//   _MonthlyData(this.label, this.amount, this.color);
// }



import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:receipt_sync/controllers/home_controller.dart';
import 'package:receipt_sync/network/api_clients.dart';
import 'package:receipt_sync/utils/global.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../../network/api_constant.dart';
import '../../../utils/constants.dart';
import '../../../utils/shared_prefs.dart';

// ----------------------------
// Insight screen + API model
// ----------------------------

class InsightScreen extends StatefulWidget {
  const InsightScreen({super.key});

  @override
  State<InsightScreen> createState() => _InsightScreenState();
}

class _InsightScreenState extends State<InsightScreen> {
  HomeController _homeController = Get.put(HomeController());
  int _bottomIndex = 2;

  final Color purple = AppColors.primary;
  String formatDate(DateTime d) => DateFormat("d MMM yyyy").format(d);

  int? selectedMonthIndex;
  int? selectedYear;

  final List<String> months = const [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  List<int> get years {
    final now = DateTime.now();
    final end = now.year - 10;
    final start = now.year;
    return List<int>.generate(start - end + 1, (i) => start - i);
  }

  String monthLabel() => selectedMonthIndex != null ? months[selectedMonthIndex!] : 'Select month';
  String yearLabel() => selectedYear != null ? selectedYear!.toString() : 'Select year';
  DateTime? from;
  DateTime? to;
bool isLogin = false;



  @override
  void initState() {
    _homeController.fetchInsights(showLoader: true);
    super.initState();

  }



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
          if (to != null && to!.isBefore(from!)) {
            to = from;
          }
        } else {
          to = picked;
          if (from != null && from!.isAfter(to!)) {
            from = to;
          }
        }
      });
    }
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Expense Analysis',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    return Row(
      children: [
        Expanded(
          child: PopupMenuButton<int>(
            position: PopupMenuPosition.under,
            onSelected: (index) => setState(() => selectedMonthIndex = index),
            itemBuilder: (context) => List<PopupMenuEntry<int>>.generate(
              months.length,
                  (i) => PopupMenuItem<int>(
                value: i,
                child: Text(months[i]),
              ),
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(color: Colors.grey.shade300, blurRadius: 5, offset: const Offset(0, 6)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Month",
                    style: TextStyle(
                      fontSize: 13,
                      color: Color(0xFF9E9E9E),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    monthLabel(),
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF212121),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: PopupMenuButton<int>(
            onSelected: (year) => setState(() => selectedYear = year),
            position: PopupMenuPosition.under,
            itemBuilder: (context) => years
                .map(
                  (y) => PopupMenuItem<int>(
                value: y,
                child: Text(y.toString()),
              ),
            )
                .toList(),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(color: Colors.grey.shade300, blurRadius: 5, offset: const Offset(0, 6)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Year",
                    style: TextStyle(
                      fontSize: 13,
                      color: Color(0xFF9E9E9E),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    yearLabel(),
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF212121),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryCards() {
    return Row(
      children: [
        Expanded(child: _infoSmallCard(Icons.receipt_long, "Total Receipts", _homeController.totalReceipts.toString())),
        const SizedBox(width: 12),
        Expanded(child: _infoSmallCard(Icons.category, "Categories", _homeController.categoriesCount.toString())),
      ],
    );
  }

  Widget _infoSmallCard(IconData icon, String label, String value) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 5, offset: Offset(0, 6))],
      ),
      child: Row(
        children: [
          Icon(icon, color: purple, size: 40),
          const SizedBox(width: 7),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(fontSize: 14, color: Colors.black)),
              const SizedBox(height: 2),
              Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDonutChartCard() {
    return _chartCard(
      title: "Spending by Category",
      child: Column(
        children: [
          SizedBox(
            height: Get.height * 0.22,
            child: SfCircularChart(
              margin: EdgeInsets.zero,
              borderWidth: 0,
              legend: const Legend(isVisible: false),
              series: <DoughnutSeries<CategoryModel, String>>[
                DoughnutSeries<CategoryModel, String>(
                  dataSource: _homeController.insightsCategories,
                  xValueMapper: (data, _) => data.name,
                  yValueMapper: (data, _) => data.amount,
                  pointColorMapper: (data, _) => data.color,
                  innerRadius: '50%',
                  dataLabelMapper: (data, _) {
                    final pct = _homeController.totalSpending > 0 ? (data.amount / _homeController.totalSpending * 100) : 0.0;
                    return '${pct.toStringAsFixed(0)}%';
                  },
                  dataLabelSettings: const DataLabelSettings(isVisible: true),
                ),
              ],
            ),
          ),
          Wrap(
            spacing: 10,
            runSpacing: 5,
            children: _homeController.insightsCategories
                .map(
                  (c) => Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(color: c.color, shape: BoxShape.circle),
                  ),
                  const SizedBox(width: 6),
                  Text(c.name == ""? "Unnamed": c.name, style: TextStyle(fontSize: 12)),
                ],
              ),
            )
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildBarChartCard() {
    return _chartCard(
      title: "Previous Months Spending",
      child: SizedBox(
        height: Get.height * 0.21,
        child: SfCartesianChart(
          margin: EdgeInsets.only(top: 5),
          primaryXAxis: CategoryAxis(labelStyle: const TextStyle(fontWeight: FontWeight.bold)),
          primaryYAxis: NumericAxis(isVisible: false),
          plotAreaBorderWidth: 0,
          series: <CartesianSeries>[
            ColumnSeries<MonthlyModel, String>(
              isTrackVisible: false,
              dataSource: _homeController.monthlySpendings,
              xValueMapper: (data, _) => data.label,
              yValueMapper: (data, _) => data.amount,
              pointColorMapper: (data, _) => data.color,
              dataLabelSettings: const DataLabelSettings(isVisible: true),
              borderRadius: BorderRadius.all(Radius.circular(10)),
              spacing: 0.0,
            ),
          ],
        ),
      ),
    );
  }

  Widget _chartCard({required String title, required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 5, offset: Offset(0, 6))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          child,
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bg = const Color(0xFFF6F4FA);

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
          child: Column(
            children: [
              _buildHeader(),
              const SizedBox(height: 8),
              _buildFilters(),
              const SizedBox(height: 18),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: ()async {
                    await _homeController.fetchInsights(showLoader: false);
                    return;
                  },
                  child: SingleChildScrollView(
                    // physics: BouncingScrollPhysics(),
                    child: Obx(
                      ()=> Column(
                        children: [
                          _buildSummaryCards(),

                          const SizedBox(height: 10),

                          if (_homeController.insightsLoading.value) ...[
                            const SizedBox(height: 20),
                            const Center(child: CircularProgressIndicator()),
                          ] else if (_homeController.insightsError != null) ...[
                            const SizedBox(height: 20),
                            Text('Error: \$_error'),
                            const SizedBox(height: 8),
                            ElevatedButton(onPressed:()=> _homeController.fetchInsights(showLoader: true), child: const Text('Retry')),
                          ] else ...[
                            Text(
                              '\$${_homeController.totalSpending.toStringAsFixed(2)}',
                              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: purple),
                            ),

                            const SizedBox(height: 12),
                            _buildDonutChartCard(),
                            const SizedBox(height: 16),
                            _buildBarChartCard(),
                            const SizedBox(height: 32),
                          ],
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
    );
  }
}

// ----------------------------
// Models
// ----------------------------

class CategoryModel {
  final String name;
  final double amount;
  final Color color;

  CategoryModel({required this.name, required this.amount, required this.color});
}

class MonthlyModel {
  final String label;
  final double amount;
  final Color color;

  MonthlyModel({required this.label, required this.amount, required this.color});

  MonthlyModel copyWith({String? label, double? amount, Color? color}) {
    return MonthlyModel(
      label: label ?? this.label,
      amount: amount ?? this.amount,
      color: color ?? this.color,
    );
  }
}
