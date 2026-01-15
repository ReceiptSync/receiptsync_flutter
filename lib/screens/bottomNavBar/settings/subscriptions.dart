import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:receipt_sync/utils/global.dart';

import '../../../utils/assets.dart';
import '../../../utils/screen_tracker.dart';
import '../bottom_nav_screen.dart';
//
// class SubcriptionsScreen extends StatefulWidget {
//   const SubcriptionsScreen({super.key, this.from = ""});
//  final String from;
//   @override
//   State<SubcriptionsScreen> createState() => _SubcriptionsScreenState();
// }
//
// class _SubcriptionsScreenState extends State<SubcriptionsScreen> {
//   String _selectedPlanId = 'pro_monthly';
//
//   final Color _purple = const Color(0xFF6D2DAA);
//   final Color _mutedGray = const Color(0xFFBDBDBD);
//
//   void _selectPlan(String id) => setState(() => _selectedPlanId = id);
//
//   void _onPrimaryPressed(bool selected) {
//     if(selected){
//       if(widget.from=="scan"){
//        Get.until((route)=> route.settings.name == "/ReceiptDetailScreen");
//       }else if(widget.from == "login"){
//        Get.offAll(()=>BottomNavScreen());
//       }else{
//        Get.back();
//       }
//     }
//
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         title: Text(
//           'Choose Your Plan',
//           style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500, fontSize: 18),
//         ),
//       ),
//       bottomNavigationBar: Container(
//         color: AppColors.primary.withValues(alpha: 0.1),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             const SizedBox(height: 10),
//
//             // footer note
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [Text('7-day free trial, cancel anytime', style: TextStyle(color: Colors.grey.shade900, fontSize: 14))],
//             ),
//
//             const SizedBox(height: 15),
//           ],
//         ),
//       ),
//       body: SafeArea(
//         child: Column(
//           children: [
//             // Cards area
//             Expanded(
//               child: SingleChildScrollView(
//                 padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                 child: Column(
//                   children: [
//                     PlanCard(
//                       id: 'pro_monthly',
//                       title: 'Pro Monthly',
//                       priceLine: '\$24.99/month',
//                       accent: _purple,
//                       selected: _selectedPlanId == 'pro_monthly',
//                       perks: const ['Unlimited receipts', 'Google Sheets sync', 'AI extraction', 'Priority support'],
//                       primaryLabel: _selectedPlanId == 'pro_monthly' ? 'Start Free Trial' : 'Select',
//                       onTap: () => _selectPlan('pro_monthly'),
//                       onPrimaryPressed:() {
//                         _onPrimaryPressed(_selectedPlanId == 'pro_monthly');
//                       },
//                     ),
//
//                     const SizedBox(height: 16),
//
//                     PlanCard(
//                       id: 'pro_yearly',
//                       title: 'Pro Yearly',
//                       priceLine: '\$249/year',
//                       smallBadge: 'Save \$50',
//                       accent: _purple,
//                       selected: _selectedPlanId == 'pro_yearly',
//                       perks: const ['Unlimited receipts', 'Google Sheets sync', 'AI extraction', 'Priority support'],
//                       primaryLabel: _selectedPlanId == 'pro_yearly' ? 'Start Free Trial' : 'Select',
//                       onTap: () => _selectPlan('pro_yearly'),
//                       onPrimaryPressed: () {
//                         _onPrimaryPressed(_selectedPlanId == 'pro_yearly');
//                       },
//                     ),
//
//                     const SizedBox(height: 16),
//
//                     PlanCard(
//                       id: 'basic',
//                       title: 'Basic',
//                       priceLine: '\$0/month',
//                       accent: _purple,
//                       selected: _selectedPlanId == 'basic',
//                       perks: const ['Unlimited receipts', 'Google Sheets sync', 'AI extraction', 'Priority support'],
//                       primaryLabel: _selectedPlanId == 'basic' ? 'Start Free Trial' : 'Select',
//                       onTap: () => _selectPlan('basic'),
//                       onPrimaryPressed: () {
//                         _onPrimaryPressed(_selectedPlanId == 'basic');
//                       },
//                     ),
//                     const SizedBox(height: 22),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class PlanCard extends StatelessWidget {
//   final String id;
//   final String title;
//   final String priceLine;
//   final String? smallBadge;
//   final Color accent;
//   final bool selected;
//   final List<String> perks;
//   final String primaryLabel;
//   final VoidCallback onTap;
//   final VoidCallback onPrimaryPressed;
//
//   const PlanCard({
//     super.key,
//     required this.id,
//     required this.title,
//     required this.priceLine,
//     this.smallBadge,
//     required this.accent,
//     required this.selected,
//     required this.perks,
//     required this.primaryLabel,
//     required this.onTap,
//     required this.onPrimaryPressed,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     final borderColor = selected ? accent : Colors.grey.shade300;
//     final bg = selected ? Colors.white : Colors.white;
//     final cardShadow = selected
//         ? [const BoxShadow(color: Color(0x1A000000), offset: Offset(0, 8), blurRadius: 18)]
//         : [const BoxShadow(color: Color(0x0A000000), offset: Offset(0, 6), blurRadius: 12)];
//
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         width: double.infinity,
//         padding: const EdgeInsets.all(14),
//         decoration: BoxDecoration(
//           color: bg,
//           borderRadius: BorderRadius.circular(14),
//           border: Border.all(color: borderColor, width: selected ? 2.5 : 1.0),
//           boxShadow: cardShadow,
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             // header row: title + optional badge
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 if (smallBadge != null) Expanded(child: SizedBox(width: 20)),
//                 Expanded(
//                   child: Column(
//                     children: [
//                       Text(
//                         title,
//                         textAlign: TextAlign.center,
//                         style: TextStyle(color: selected ? accent : Colors.grey.shade800, fontSize: 18, fontWeight: FontWeight.w600),
//                       ),
//                       const SizedBox(height: 6),
//                       Text(
//                         priceLine,
//                         textAlign: TextAlign.center,
//                         style: TextStyle(color: Colors.grey.shade800, fontSize: 14, fontWeight: FontWeight.w500),
//                       ),
//                     ],
//                   ),
//                 ),
//                 if (smallBadge != null)
//                   Expanded(
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.end,
//                       children: [
//                         Container(
//                           margin: const EdgeInsets.only(left: 8),
//                           padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
//                           decoration: BoxDecoration(color: Colors.purple.shade50, borderRadius: BorderRadius.circular(12)),
//                           child: Text(
//                             smallBadge!,
//                             style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700, fontSize: 12),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//               ],
//             ),
//
//             const SizedBox(height: 12),
//
//             // perks
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: perks
//                   .map(
//                     (p) => Padding(
//                       padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 6),
//                       child: Row(
//                         children: [
//                           Icon(Icons.check_circle, size: 18, color: selected ? accent : Colors.grey.shade500),
//                           const SizedBox(width: 7),
//                           Expanded(
//                             child: Text(
//                               p,
//                               style: TextStyle(
//                                 fontSize: 14,
//                                 color: selected ? Colors.black87 : Colors.grey.shade500,
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   )
//                   .toList(),
//             ),
//
//             const SizedBox(height: 14),
//
//             // CTA button
//             SizedBox(
//               height: 46,
//               child: ElevatedButton(
//                 onPressed: onPrimaryPressed,
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: selected ? accent : Colors.grey.shade300,
//                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//                   elevation: selected ? 3 : 0,
//                 ),
//                 child: Text(
//                   primaryLabel,
//                   style: TextStyle(
//                     color: selected ? Colors.white : Colors.grey.shade800,
//                     fontFamily: myFontFamily,
//                     fontWeight: FontWeight.w500,
//                     fontSize: 16,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';


class SubcriptionsScreen extends StatefulWidget {
  const SubcriptionsScreen({super.key});
  @override
  State<SubcriptionsScreen> createState() => _SubcriptionsScreenState();
}

class _SubcriptionsScreenState extends State<SubcriptionsScreen> {
  bool yearlySelected = true;

  Widget _topBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        TextButton.icon(
          onPressed: () => Navigator.maybePop(context),
          icon: const Icon(Icons.arrow_back_ios, color: Color(0xFF6B3B9A), size: 18),
          label: const Text('Back', style: TextStyle(color: Color(0xFF6B3B9A))),
        ),
        IconButton(
          onPressed: () => Navigator.maybePop(context),
          icon: const Icon(Icons.close, color: Color(0xFF6B3B9A)),
        )
      ],
    );
  }

  Widget _featureRow(String icon, String text) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            // color: Colors.deepPurple.shade50,
            borderRadius: BorderRadius.circular(10),
          ),
          alignment: Alignment.center,
          child: Text(icon,style: const TextStyle(fontSize: 16) ),
        ),
        const SizedBox(width: 12),
        SizedBox(
            width: Get.width*0.5,
            child: Text(text, style: const TextStyle(fontSize: 16))),
      ],
    );
  }

  Widget _priceCard({
    required bool selected,
    required String label,
    required String priceMain,
    required String sub,
    String? badge,
    VoidCallback? onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration:  Duration(milliseconds: 220),
          padding:  EdgeInsets.all(8),
          // height: Get.height*0.19,
          decoration: BoxDecoration(
            color: selected ? Colors.white : Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: selected ? const Color(0xFF7C1AFF) : Colors.grey.shade300, width: selected ? 2.0 : 1.0),
            boxShadow: selected ? [BoxShadow(color: Colors.purple.withOpacity(0.12), blurRadius: 12, offset: const Offset(0,6))] : [BoxShadow(color: Colors.black12, blurRadius: 6, offset: const Offset(0,3))],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // top row: label and optional badge
              Row(
                children: [
                  Text(label, style: TextStyle(fontSize: 13, color: Colors.grey.shade700, fontWeight: FontWeight.w600)),
                  const Spacer(),
                  Icon(selected ? Icons.radio_button_checked : Icons.radio_button_off, color: selected ? const Color(0xFF7C1AFF) : Colors.grey),
                  // if (badge != null)
                  //   Container(
                  //     padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  //     decoration: BoxDecoration(
                  //       color: const Color(0xFFEEF2FF),
                  //       borderRadius: BorderRadius.circular(12),
                  //     ),
                  //     child: Text(badge, style: const TextStyle(fontSize: 12, color: Color(0xFF4A00E0), fontWeight: FontWeight.w700)),
                  //   )
                ],
              ),
              const SizedBox(height: 8),
              Text(priceMain, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: selected ? const Color(0xFF34124A) : Colors.black)),
              const SizedBox(height: 6),
              Text(sub, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void initState() {
    ScreenTracker.start(Get.currentRoute);
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    ScreenTracker.stop(Get.currentRoute);
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Constrain width for large screens

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(),

      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Container(

              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // _topBar(),
                  // const SizedBox(height: 6),

                  Image.asset(AppAssets.receipt3Img,height: Get.height*0.2),

                  const SizedBox(height: 18),

                  // Title
                  const Center(
                    child: Text(
                      'Access all of\nReceiptSync',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Feature list
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      _featureRow('🔍', 'Unlimited receipt scans'),
                      // const SizedBox(height: 8),
                      _featureRow('🤖', 'AI-powered extraction'),
                      // const SizedBox(height: 8),
                      _featureRow('📊', 'Google Sheets sync'),
                      // const SizedBox(height: 8),
                      _featureRow("⚡", 'Instant categorization'),
                    ],
                  ),

                  const SizedBox(height: 22),

                  // Bottom white panel with pricing options
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 14, offset: const Offset(0,8))],
                    ),
                    child: Column(
                      children: [
                        // Toggle label row (Yearly / Monthly)
                        // Row(
                        //   children: [
                        //     GestureDetector(
                        //       onTap: () => setState(() => yearlySelected = true),
                        //       child: Container(
                        //         padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                        //         decoration: BoxDecoration(
                        //           color: yearlySelected ? Colors.deepPurple.shade50 : Colors.transparent,
                        //           borderRadius: BorderRadius.circular(12),
                        //         ),
                        //         child: const Text('Yearly', style: TextStyle(fontWeight: FontWeight.w700)),
                        //       ),
                        //     ),
                        //     const SizedBox(width: 12),
                        //     GestureDetector(
                        //       onTap: () => setState(() => yearlySelected = false),
                        //       child: Container(
                        //         padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                        //         decoration: BoxDecoration(
                        //           color: !yearlySelected ? Colors.deepPurple.shade50 : Colors.transparent,
                        //           borderRadius: BorderRadius.circular(12),
                        //         ),
                        //         child: const Text('Monthly', style: TextStyle(fontWeight: FontWeight.w700)),
                        //       ),
                        //     ),
                        //     const Spacer(),
                        //     // small radio indicators
                        //     Row(
                        //       children: [
                        //         Icon(yearlySelected ? Icons.radio_button_checked : Icons.radio_button_off, color: yearlySelected ? const Color(0xFF7C1AFF) : Colors.grey),
                        //         const SizedBox(width: 8),
                        //         Icon(!yearlySelected ? Icons.radio_button_checked : Icons.radio_button_off, color: !yearlySelected ? const Color(0xFF7C1AFF) : Colors.grey),
                        //       ],
                        //     )
                        //   ],
                        // ),

                        const SizedBox(height: 12),

                        // Two price cards
                        Row(
                          children: [
                            _priceCard(
                              selected: yearlySelected,
                              label: 'Yearly',
                              badge: 'Save 20%',
                              priceMain: '\$79.99/year',
                              sub: '\6.66/month',
                              onTap: () => setState(() => yearlySelected = true),
                            ),
                            const SizedBox(width: 12),
                            _priceCard(
                              selected: !yearlySelected,
                              label: 'Monthly',
                              priceMain: '\$9.99/month',
                              sub: '',
                              onTap: () => setState(() => yearlySelected = false),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),
                        const Text('Nothing due today', style: TextStyle(color: Colors.green, fontWeight: FontWeight.w700)),

                        const SizedBox(height: 14),

                        // CTA
                        SizedBox(
                          width: double.infinity,
                          height: 40,
                          child: FilledButton(
                            style: FilledButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                            ),
                            onPressed: () {

                            },
                            child: const Text('Continue', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                          ),
                        ),

                        const SizedBox(height: 8),
                        const Text('3-day free trial, then \$79.99/year', style: TextStyle(fontSize: 12, color: Colors.black54)),
                      ],
                    ),
                  ),

                  const SizedBox(height: 18),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
