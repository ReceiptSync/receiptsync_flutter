import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:receipt_sync/utils/global.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class InsightScreen extends StatefulWidget {
  const InsightScreen({super.key});

  @override
  State<InsightScreen> createState() => _InsightScreenState();
}

class _InsightScreenState extends State<InsightScreen> {
  int _bottomIndex = 2;

  final Color purple = AppColors.primary;

  // Sample category data (replace with your real data)
  final List<_CategoryData> _categories = [
    _CategoryData('Food', 38, Colors.orange),
    _CategoryData('General', 19, const Color(0xFF7E57C2)),
    _CategoryData('Transport', 17, const Color(0xFF8BC34A)),
    _CategoryData('Entertainment', 14, const Color(0xFFFFC928)),
    _CategoryData('Utilities', 12, Colors.blue),
  ];

  // Monthly data (replace with real amounts)
  final List<_MonthlyData> _months = [
    _MonthlyData('JAN', 280, Colors.purple),
    _MonthlyData('FEB', 350, Colors.orange),
    _MonthlyData('MAR', 420, const Color(0xFF8BC34A)),
    _MonthlyData('APR', 310, const Color(0xFFFFC928)),
    _MonthlyData('MAY', 440.50, Colors.purple),
  ];

  double get total => _months.fold(0.0, (sum, e) => sum + e.amount);

  @override
  Widget build(BuildContext context) {
    final bg = const Color(0xFFF6F4FA);

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            children: [
              _buildHeader(),

              const SizedBox(height: 8),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      _buildSummaryCards(),

                      const SizedBox(height: 10),
                      Text(
                        '\$${total.toStringAsFixed(2)}',
                        style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: purple),
                      ),

                      const SizedBox(height: 12),
                      _buildDonutChartCard(),
                      const SizedBox(height: 16),
                      _buildBarChartCard(),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // -----------------------------------------------------------
  // UI SECTIONS
  // -----------------------------------------------------------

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

  Widget _buildSummaryCards() {
    return Row(
      children: [
        Expanded(child: _infoSmallCard(Icons.receipt_long, "Total Receipts", "6")),
        const SizedBox(width: 12),
        Expanded(child: _infoSmallCard(Icons.category, "Categories", "5")),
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

  // -----------------------------------------------------------
  // Syncfusion Donut Chart
  // -----------------------------------------------------------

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
              series: <DoughnutSeries<_CategoryData, String>>[
                DoughnutSeries<_CategoryData, String>(
                  dataSource: _categories,
                  xValueMapper: (data, _) => data.name,
                  yValueMapper: (data, _) => data.percent,
                  pointColorMapper: (data, _) => data.color,
                  innerRadius: '50%',
                  dataLabelMapper: (data, _) => '${data.percent}%',
                  dataLabelSettings: const DataLabelSettings(isVisible: true),
                ),
              ],
            ),
          ),
          Wrap(
            spacing: 10,
            runSpacing: 5,
            children: _categories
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
                      Text(c.name, style: TextStyle(fontSize: 12)),
                    ],
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }

  // -----------------------------------------------------------
  // Syncfusion Bar Chart
  // -----------------------------------------------------------

  Widget _buildBarChartCard() {
    return _chartCard(
      title: "Monthly Spending",
      child: SizedBox(
        height: Get.height * 0.21,
        child: SfCartesianChart(
          margin: EdgeInsets.only(top: 5),
          primaryXAxis: CategoryAxis(labelStyle: const TextStyle(fontWeight: FontWeight.bold)),
          primaryYAxis: NumericAxis(isVisible: false),

          plotAreaBorderWidth: 0,

          series: <CartesianSeries>[
            ColumnSeries<_MonthlyData, String>(
              isTrackVisible: false,
              dataSource: _months,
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

  // -----------------------------------------------------------
  // Shared Card UI
  // -----------------------------------------------------------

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
}

class _CategoryData {
  final String name;
  final int percent;
  final Color color;
  _CategoryData(this.name, this.percent, this.color);
}

class _MonthlyData {
  final String label;
  final double amount;
  final Color color;
  _MonthlyData(this.label, this.amount, this.color);
}
