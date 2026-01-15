import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:receipt_sync/controllers/home_controller.dart';
import 'package:receipt_sync/utils/global.dart';
import 'package:shimmer/shimmer.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import '../../../utils/assets.dart';
import '../../../utils/screen_tracker.dart';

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

  int? selectedMonthIndex = DateTime.now().month - 1;
  int? selectedYear = DateTime.now().year;

  bool showFilterLoader = false;

  final List<String> months = const ['January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'];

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
    ScreenTracker.start(Get.currentRoute);
    _homeController.fetchInsights(showLoader: true, month: monthLabel(), year: yearLabel());
    super.initState();
  }

  @override
  void dispose() {
    ScreenTracker.stop(Get.currentRoute);
    // TODO: implement dispose
    super.dispose();
  }



  Future<void> pickDate(BuildContext ctx, bool isFrom) async {
    final DateTime initial = isFrom ? (from ?? DateTime.now()) : (to ?? DateTime.now());
    final DateTime firstDate = DateTime(2000);
    final DateTime lastDate = DateTime(2100);

    final picked = await showDatePicker(context: ctx, initialDate: initial, firstDate: firstDate, lastDate: lastDate);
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
            onSelected: (index) async {
              setState(() {
                showFilterLoader = true;
                selectedMonthIndex = index;
              });

              await _homeController.fetchInsights(showLoader: false, month: monthLabel(), year: yearLabel());
              setState(() {
                showFilterLoader = false;
              });
            },
            color: Colors.white,

            itemBuilder: (context) => List<PopupMenuEntry<int>>.generate(months.length, (i) => PopupMenuItem<int>(value: i, child: Text(months[i]))),
            child: Stack(
              children: [
                Container(
                  padding: const EdgeInsets.only(left: 10, top: 5, bottom: 5, right: 4),
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey.shade300),
                    // boxShadow: [
                    //   BoxShadow(color: Colors.grey.shade300, blurRadius: 5, offset: const Offset(0, 6)),
                    // ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        monthLabel(),
                        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Color(0xFF212121)),
                      ),
                      Spacer(),
                      Icon(Icons.keyboard_arrow_down),
                    ],
                  ),
                ),
                Positioned(
                  // top: -5,
                  left: 10,
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 0, horizontal: 12),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(100)),
                    child: Text(
                      "Month",
                      style: TextStyle(fontSize: 10, color: Color(0xFF9E9E9E), fontWeight: FontWeight.w500),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: PopupMenuButton<int>(
            onSelected: (year) async {
              setState(() {
                showFilterLoader = true;
                selectedYear = year;
              });

              await _homeController.fetchInsights(showLoader: false, month: monthLabel(), year: yearLabel());
              setState(() {
                showFilterLoader = false;
              });
            },
            position: PopupMenuPosition.under,
            color: Colors.white,
            itemBuilder: (context) => years.map((y) => PopupMenuItem<int>(value: y, child: Text(y.toString()))).toList(),
            child: Stack(
              children: [
                Container(
                  padding: const EdgeInsets.only(left: 10, top: 5, bottom: 5, right: 4),
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey.shade300),
                    // boxShadow: [
                    //   BoxShadow(color: Colors.grey.shade300, blurRadius: 5, offset: const Offset(0, 6)),
                    // ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        yearLabel(),
                        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Color(0xFF212121)),
                      ),
                      Spacer(),
                      Icon(Icons.keyboard_arrow_down),
                    ],
                  ),
                ),
                Positioned(
                  // top: -5,
                  left: 10,
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 0, horizontal: 12),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(100)),
                    child: Text(
                      "Year",
                      style: TextStyle(fontSize: 10, color: Color(0xFF9E9E9E), fontWeight: FontWeight.w500),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryCards() {
    if (showFilterLoader) {
      return Row(
        children: [
          // Expanded(
          //   child: Shimmer.fromColors(
          //     baseColor: Colors.grey,
          //     highlightColor: Colors.grey.shade300,
          //     child: _infoSmallCard(Icons.receipt_long, "Total Receipts", _homeController.totalReceipts.toString()),
          //   ),
          // ),
          // const SizedBox(width: 12),
          // Expanded(
          //   child: Shimmer.fromColors(baseColor: Colors.grey, highlightColor: Colors.grey.shade300, child: _infoSmallCard(Icons.category, "Categories", _homeController.categoriesCount.toString())),
          // ),

          Expanded(
            child: Shimmer.fromColors(
              baseColor: Colors.grey,
              highlightColor: Colors.grey.shade300,
              child: _infoSmallCard(
                Image.asset(
                  AppAssets.receipt_icon, // your asset image path
                  height: 37,
                  width: 37,
                  fit: BoxFit.contain,
                ),
                "Total Receipts:",
                _homeController.totalReceipts.toString(),
                AppColors.primary
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Shimmer.fromColors(
              baseColor: Colors.grey,
              highlightColor: Colors.grey.shade300,
              child: _infoSmallCard(
                Image.asset(
                  AppAssets.open_folder, // your asset image path
                  height: 37,
                  width: 37,
                  fit: BoxFit.contain,
                ),
                "Categories:",
                _homeController.categoriesCount.toString(),
                Colors.cyan,
              ),
            ),
          ),
        ],
      );
    }
    return Row(
      children: [
        Expanded(
          child: _infoSmallCard(
            Image.asset(
              AppAssets.receipt_icon, // your asset path
              height: 35,
              width: 35,
              fit: BoxFit.contain,
            ),
            "Total Receipts:",
            _homeController.categoriesCount.toString(),
              AppColors.primary
          ),
        ),
        // Expanded(child: _infoSmallCard(Icons.receipt_long, "Total Receipts", _homeController.totalReceipts.toString())),
        const SizedBox(width: 12),
        Expanded(
          child: _infoSmallCard(
            Image.asset(
              AppAssets.open_folder, // your asset path
              height: 35,
              width: 35,
              color: AppColors.warning,
              fit: BoxFit.contain,
            ),
            "Categories:",
            _homeController.categoriesCount.toString(),
              AppColors.warning
          ),
        ),

        // Expanded(child: _infoSmallCard(Icons.category, "Categories", _homeController.categoriesCount.toString())),
      ],
    );
  }

  // Widget _infoSmallCard(IconData icon, String label, String value) {
  //   Color innerColor = AppColors.primary;
  //   return Container(
  //     padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
  //     decoration: BoxDecoration(
  //       color: AppColors.primary.withAlpha(20),
  //       borderRadius: BorderRadius.circular(12),
  //       // boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 5, offset: Offset(0, 6))],
  //     ),
  //     child:
  //
  //     // Row(
  //     //   mainAxisAlignment: MainAxisAlignment.center,
  //     //   children: [
  //     //     Icon(icon, color:   innerColor, size: 25),
  //     //     // const SizedBox(width: 10),
  //     //     Column(
  //     //       crossAxisAlignment: CrossAxisAlignment.center,
  //     //       children: [
  //     //         // const SizedBox(height: 2),
  //     //         // Text(
  //     //         //   value,
  //     //         //   style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: innerColor),
  //     //         // ),
  //     //         Text(
  //     //           label,
  //     //           style: TextStyle(fontSize: 14, color: Colors.black, fontWeight: FontWeight.w500),
  //     //         ),
  //     //         Text(
  //     //           value,
  //     //           style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: innerColor),
  //     //         ),
  //     //       ],
  //     //     ),
  //     //   ],
  //     // ),
  //
  //
  //   );
  // }
  Widget _infoSmallCard(
      Widget iconWidget,
      String label,
      String value,
      Color? labelColor,
      ) {
    Color innerColor = AppColors.primary;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.primary.withAlpha(20),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: iconWidget,
          ),
          const SizedBox(width: 5),
          Padding(
            padding: const EdgeInsets.only(top: 5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style:  TextStyle(
                    fontSize: 13,
                    color: labelColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color:   AppColors.text,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDonutChartCard() {
    return _chartCard(
      title: _homeController.insightsCategories.isEmpty ? "" : "Spending by Category",
      child: Column(
        children: [
          if (showFilterLoader)
            SizedBox(
              height: Get.height * 0.22,
              child: Shimmer.fromColors(
                baseColor: Colors.grey,
                highlightColor: Colors.grey.shade300,

                child: SfCircularChart(
                  margin: EdgeInsets.zero,
                  borderWidth: 0,
                  legend: const Legend(isVisible: false),
                  series: <DoughnutSeries<CategoryModel, String>>[
                    DoughnutSeries<CategoryModel, String>(
                      animationDuration: 0,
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
            )
          else if (_homeController.insightsCategories.isEmpty)
            SizedBox()
          else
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
                      Text(c.name == "" ? "Unnamed" : c.name, style: TextStyle(fontSize: 12)),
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
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 5, offset: Offset(0, 6))],
      ),
      child: Column(
        spacing: 6,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Previous Months Spending", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          SizedBox(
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
        ],
      ),
    );
  }

  Widget _chartCard({required String title, required Widget child}) {
    return Container(
      width: double.infinity,
      // padding: const EdgeInsets.all(14),
      // decoration: BoxDecoration(
      //   color: Colors.white,
      //   borderRadius: BorderRadius.circular(14),
      //   boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 5, offset: Offset(0, 6))],
      // ),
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
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.only(left: 20),
          child: Text(
            'Expense Analysis',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black),
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 10),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async {
                  await _homeController.fetchInsights(showLoader: false, month: monthLabel(), year: yearLabel());
                  return;
                },
                child: SingleChildScrollView(
                  // physics: BouncingScrollPhysics(),
                  child: Obx(
                    () => Column(
                      children: [
                        if (_homeController.insightsLoading.value) ...[
                          const SizedBox(height: 20),
                          const Center(child: CircularProgressIndicator()),
                        ] else if (_homeController.insightsError != null) ...[
                          const SizedBox(height: 20),
                          Text('Error: ${_homeController.insightsError}'),
                          const SizedBox(height: 8),
                          ElevatedButton(
                            onPressed: () => _homeController.fetchInsights(showLoader: true, month: monthLabel(), year: yearLabel()),

                            child: Text('Retry', style: TextStyle(color: Colors.white)),
                          ),
                        ] else ...[
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
                            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 5, offset: Offset(0, 6))],
                            ),
                            child: Column(
                              children: [
                                const SizedBox(height: 18),
                                _buildFilters(),
                                const SizedBox(height: 10),
                                if (showFilterLoader)
                                  Shimmer.fromColors(
                                    baseColor: Colors.grey,
                                    highlightColor: Colors.grey.shade300,
                                    child: Text(
                                      '$currency${_homeController.totalSpending.toStringAsFixed(2)}',
                                      style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: purple),
                                    ),
                                  )
                                else
                                  Text(
                                    '$currency${_homeController.totalSpending.toStringAsFixed(2)}',
                                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: purple),
                                  ),
                                const SizedBox(height: 18),
                                _buildSummaryCards(),
                                const SizedBox(height: 12),
                                _buildDonutChartCard(),
                                const SizedBox(height: 12),
                              ],
                            ),
                          ),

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
    return MonthlyModel(label: label ?? this.label, amount: amount ?? this.amount, color: color ?? this.color);
  }
}
