import 'package:flutter/material.dart';
import 'package:receipt_sync/screens/bottomNavBar/settings/settings.dart';
import 'package:receipt_sync/utils/global.dart';

import 'history/history_screen.dart';
import 'home/home_screen.dart';
import 'home/insights.dart';

class BottomNavScreen extends StatefulWidget {
  const BottomNavScreen({super.key});

  @override
  State<BottomNavScreen> createState() => _BottomNavScreenState();
}

class _BottomNavScreenState extends State<BottomNavScreen> {
  int _currentIndex = 0;

  final Color _selectedColor = AppColors.primary;
  final Color _unselectedColor = Colors.grey;

  late  List<Widget> _pages;
  @override
  void initState() {
    // TODO: implement initState
    getCurrencySymbol();
    _pages = [
      HomeScreen(callBack: (index){
        _currentIndex = index;
        setState(() {

        });
      }),
      const HistoryScreen(),
      const InsightScreen(),
      const SettingsScreen(),
    ];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(
            top: BorderSide(color: Color(0xFFE0E0E0), width: 1),
          ),
        ),
        padding: const EdgeInsets.only(top: 0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildNavItem(
              index: 0,
              icon: Icons.qr_code_2,
              label: 'Scan',
            ),
            _buildNavItem(
              index: 1,
              icon: Icons.access_time,
              label: 'History',
            ),
            _buildNavItem(
              index: 2,
              icon: Icons.bar_chart,
              label: 'Insights',
            ),
            _buildNavItem(
              index: 3,
              icon: Icons.settings,
              label: 'Settings',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    required IconData icon,
    required String label,
  }) {
    final bool isSelected = _currentIndex == index;

    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() => _currentIndex = index);
        },
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Top purple line
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              height: 3,
              margin: const EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(
                color: isSelected ? _selectedColor : Colors.transparent,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Icon(
              icon,
              size: 28,
              color: isSelected ? _selectedColor : _unselectedColor,
            ),
            const SizedBox(height: 5),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                letterSpacing: 1,
                fontWeight: isSelected ? FontWeight.w600: FontWeight.w500,
                color: isSelected ? _selectedColor : _unselectedColor,
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
