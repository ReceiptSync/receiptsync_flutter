import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:receipt_sync/utils/global.dart';

import '../bottom_nav_screen.dart';

class SubcriptionsScreen extends StatefulWidget {
  const SubcriptionsScreen({super.key, this.from = ""});
 final String from;
  @override
  State<SubcriptionsScreen> createState() => _SubcriptionsScreenState();
}

class _SubcriptionsScreenState extends State<SubcriptionsScreen> {
  String _selectedPlanId = 'pro_monthly';

  final Color _purple = const Color(0xFF6D2DAA);
  final Color _mutedGray = const Color(0xFFBDBDBD);

  void _selectPlan(String id) => setState(() => _selectedPlanId = id);

  void _onPrimaryPressed(bool selected) {
    if(selected){
      if(widget.from=="scan"){
       Get.until((route)=> route.settings.name == "/ReceiptDetailScreen");
      }else if(widget.from == "login"){
       Get.offAll(()=>BottomNavScreen());
      }else{
       Get.back();
      }
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'Choose Your Plan',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500, fontSize: 18),
        ),
      ),
      bottomNavigationBar: Container(
        color: AppColors.primary.withValues(alpha: 0.1),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 10),

            // footer note
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [Text('7-day free trial, cancel anytime', style: TextStyle(color: Colors.grey.shade900, fontSize: 14))],
            ),

            const SizedBox(height: 15),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Cards area
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Column(
                  children: [
                    PlanCard(
                      id: 'pro_monthly',
                      title: 'Pro Monthly',
                      priceLine: '\$24.99/month',
                      accent: _purple,
                      selected: _selectedPlanId == 'pro_monthly',
                      perks: const ['Unlimited receipts', 'Google Sheets sync', 'AI extraction', 'Priority support'],
                      primaryLabel: _selectedPlanId == 'pro_monthly' ? 'Start Free Trial' : 'Select',
                      onTap: () => _selectPlan('pro_monthly'),
                      onPrimaryPressed:() {
                        _onPrimaryPressed(_selectedPlanId == 'pro_monthly');
                      },
                    ),

                    const SizedBox(height: 16),

                    PlanCard(
                      id: 'pro_yearly',
                      title: 'Pro Yearly',
                      priceLine: '\$249/year',
                      smallBadge: 'Save \$50',
                      accent: _purple,
                      selected: _selectedPlanId == 'pro_yearly',
                      perks: const ['Unlimited receipts', 'Google Sheets sync', 'AI extraction', 'Priority support'],
                      primaryLabel: _selectedPlanId == 'pro_yearly' ? 'Start Free Trial' : 'Select',
                      onTap: () => _selectPlan('pro_yearly'),
                      onPrimaryPressed: () {
                        _onPrimaryPressed(_selectedPlanId == 'pro_yearly');
                      },
                    ),

                    const SizedBox(height: 16),

                    PlanCard(
                      id: 'basic',
                      title: 'Basic',
                      priceLine: '\$0/month',
                      accent: _purple,
                      selected: _selectedPlanId == 'basic',
                      perks: const ['Unlimited receipts', 'Google Sheets sync', 'AI extraction', 'Priority support'],
                      primaryLabel: _selectedPlanId == 'basic' ? 'Start Free Trial' : 'Select',
                      onTap: () => _selectPlan('basic'),
                      onPrimaryPressed: () {
                        _onPrimaryPressed(_selectedPlanId == 'basic');
                      },
                    ),
                    const SizedBox(height: 22),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PlanCard extends StatelessWidget {
  final String id;
  final String title;
  final String priceLine;
  final String? smallBadge;
  final Color accent;
  final bool selected;
  final List<String> perks;
  final String primaryLabel;
  final VoidCallback onTap;
  final VoidCallback onPrimaryPressed;

  const PlanCard({
    super.key,
    required this.id,
    required this.title,
    required this.priceLine,
    this.smallBadge,
    required this.accent,
    required this.selected,
    required this.perks,
    required this.primaryLabel,
    required this.onTap,
    required this.onPrimaryPressed,
  });

  @override
  Widget build(BuildContext context) {
    final borderColor = selected ? accent : Colors.grey.shade300;
    final bg = selected ? Colors.white : Colors.white;
    final cardShadow = selected
        ? [const BoxShadow(color: Color(0x1A000000), offset: Offset(0, 8), blurRadius: 18)]
        : [const BoxShadow(color: Color(0x0A000000), offset: Offset(0, 6), blurRadius: 12)];

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: borderColor, width: selected ? 2.5 : 1.0),
          boxShadow: cardShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // header row: title + optional badge
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (smallBadge != null) Expanded(child: SizedBox(width: 20)),
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        title,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: selected ? accent : Colors.grey.shade800, fontSize: 18, fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        priceLine,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey.shade800, fontSize: 14, fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
                if (smallBadge != null)
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          margin: const EdgeInsets.only(left: 8),
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                          decoration: BoxDecoration(color: Colors.purple.shade50, borderRadius: BorderRadius.circular(12)),
                          child: Text(
                            smallBadge!,
                            style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700, fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),

            const SizedBox(height: 12),

            // perks
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: perks
                  .map(
                    (p) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 6),
                      child: Row(
                        children: [
                          Icon(Icons.check_circle, size: 18, color: selected ? accent : Colors.grey.shade500),
                          const SizedBox(width: 7),
                          Expanded(
                            child: Text(
                              p,
                              style: TextStyle(
                                fontSize: 14,
                                color: selected ? Colors.black87 : Colors.grey.shade500,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),

            const SizedBox(height: 14),

            // CTA button
            SizedBox(
              height: 46,
              child: ElevatedButton(
                onPressed: onPrimaryPressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: selected ? accent : Colors.grey.shade300,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  elevation: selected ? 3 : 0,
                ),
                child: Text(
                  primaryLabel,
                  style: TextStyle(
                    color: selected ? Colors.white : Colors.grey.shade800,
                    fontFamily: myFontFamily,
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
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
