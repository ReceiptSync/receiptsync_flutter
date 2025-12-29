// // import 'package:flutter/material.dart';
// // import 'package:get/get.dart';
// // import 'package:receipt_sync/screens/onboarding_screens/trial_promo_page.dart';
// // import 'package:receipt_sync/utils/assets.dart';
// // import 'package:receipt_sync/utils/global.dart';
// //
// // import '../bottomNavBar/bottom_nav_screen.dart';
// //
// // class TrialTimelinePage extends StatefulWidget {
// //   const TrialTimelinePage({super.key});
// //
// //   @override
// //   State<TrialTimelinePage> createState() => _TrialTimelinePageState();
// // }
// //
// // // class PurchaseItem{
// // //   final
// // //   PurchaseItem();
// // // }
// //
// // class _TrialTimelinePageState extends State<TrialTimelinePage> {
// //   String itemSelected = "4.99";
// //
// //   Widget stepItem({required IconData icon, required String title, required String subtitle, bool isLast = false, String? value}) {
// //     return IntrinsicHeight(
// //       child: Row(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           // Left column: icon circle + connector
// //           Column(
// //             children: [
// //               Container(
// //                 width: 46,
// //                 height: 46,
// //                 decoration: BoxDecoration(color: Colors.deepPurple.shade50, shape: BoxShape.circle),
// //                 child: Icon(icon, color: Colors.deepPurple, size: 22),
// //               ),
// //               if (!isLast) Container(width: 2, height: 40, margin: const EdgeInsets.only(top: 6), color: Colors.deepPurple.shade100),
// //             ],
// //           ),
// //
// //           const SizedBox(width: 16),
// //
// //           // Right column: texts
// //           Expanded(
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 Text(
// //                   title,
// //                   style: TextStyle(fontSize: Get.height * 0.02, fontWeight: FontWeight.w700, color: Colors.black87),
// //                 ),
// //                 const SizedBox(height: 6),
// //                 if (value != null)
// //                   RichText(
// //                     text: TextSpan(
// //                       style: TextStyle(fontSize: Get.height * 0.018, color: Colors.black54),
// //                       children: [
// //                         TextSpan(text: "You'll be charged "),
// //                         TextSpan(
// //                           text: "\$${itemSelected}",
// //                           style: TextStyle(fontSize: Get.height * 0.018, color: Colors.black, fontWeight: FontWeight.bold),
// //                         ),
// //                         TextSpan(text: "/month on [date]. Cancel anytime before to avoid charges."),
// //                       ],
// //                     ),
// //                   )
// //                 else
// //                   Text(
// //                     subtitle,
// //                     style: TextStyle(fontSize: Get.height * 0.018, color: Colors.black54),
// //                   ),
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       // Use SafeArea for nice top spacing on phones with notches
// //       backgroundColor: Colors.white,
// //       body: SafeArea(
// //         child: Column(
// //           children: [
// //             Container(
// //               color: Colors.white,
// //               padding: EdgeInsets.symmetric(horizontal: 10),
// //               child: Row(
// //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                 children: [
// //                   // BackButton(),
// //                   SizedBox(),
// //                   // IconButton(
// //                   //   onPressed: () {
// //                   //     Get.to(() => TrialPromoPage());
// //                   //   },
// //                   //   icon: Icon(Icons.clear),
// //                   // ),
// //                 ],
// //               ),
// //             ),
// //             Expanded(
// //               child: SingleChildScrollView(
// //                 padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
// //                 child: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.center,
// //                   children: [
// //                     Image.asset(AppAssets.receipt1Img, height: Get.height * 0.2),
// //
// //                     const SizedBox(height: 18),
// //
// //                     // Title
// //                     Text(
// //                       'How your ReceiptSync\nfree trial works',
// //                       textAlign: TextAlign.center,
// //                       style: TextStyle(fontSize: Get.height * 0.03, fontWeight: FontWeight.bold, color: Colors.black87),
// //                     ),
// //
// //                     const SizedBox(height: 15),
// //
// //                     // Timeline card
// //                     Container(
// //                       width: double.infinity,
// //                       padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
// //                       // decoration: BoxDecoration(
// //                       //   color: Colors.white,
// //                       //   borderRadius: BorderRadius.circular(16),
// //                       //   boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 12, offset: const Offset(0, 6))],
// //                       // ),
// //                       child: Column(
// //                         children: [
// //                           stepItem(icon: Icons.card_giftcard, title: 'Today', subtitle: 'Get unlimited access to all ReceiptSync features'),
// //                           const SizedBox(height: 6),
// //                           stepItem(icon: Icons.notifications, title: 'In 6 days', subtitle: 'Get a reminder your trial is about to end'),
// //                           const SizedBox(height: 6),
// //                           stepItem(
// //                             icon: Icons.credit_card,
// //                             title: 'In 7 days',
// //                             value: itemSelected,
// //                             subtitle: "You'll be charged \$${itemSelected}/month on [date]. Cancel anytime before to avoid charges.",
// //                             isLast: true,
// //                           ),
// //                         ],
// //                       ),
// //                     ),
// //
// //                     const SizedBox(height: 10),
// //                     Row(
// //                       spacing: 8,
// //                       children: [
// //                         Expanded(
// //                           child: _component(title: "Monthly", subtitle: "\$4.99/mon", isSelected: itemSelected == "4.99", onTap: () => setState(() => itemSelected = "4.99")),
// //                         ),
// //                         Expanded(
// //                           child: _component(title: "Yearly", subtitle: "\$2.99/mon", isSelected: itemSelected == "2.99", onTap: () => setState(() => itemSelected = "2.99")),
// //                         ),
// //                       ],
// //                     ),
// //                     const SizedBox(height: 10),
// //
// //                     // Continue CTA
// //                     SizedBox(
// //                       width: double.infinity,
// //                       // height: 40,
// //                       child: FilledButton(
// //                         style: FilledButton.styleFrom(
// //                           backgroundColor: AppColors.primary,
// //                           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
// //                         ),
// //                         onPressed: () {
// //                           Get.offAll(() => BottomNavScreen());
// //                         },
// //                         child: Text(
// //                           'Continue',
// //                           style: TextStyle(fontSize: Get.height * 0.02, fontWeight: FontWeight.w600),
// //                         ),
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// //
// //   // _component() {
// //   _component({required String title, required String subtitle, required bool isSelected, required VoidCallback onTap}) {
// //     return GestureDetector(
// //       onTap: onTap,
// //       child: AnimatedContainer(
// //         duration: const Duration(milliseconds: 200),
// //         curve: Curves.easeInOut,
// //         padding: const EdgeInsets.all(16),
// //         decoration: BoxDecoration(
// //           color: Colors.white,
// //           borderRadius: BorderRadius.circular(12),
// //           border: Border.all(color: isSelected ? AppColors.primary : Colors.grey.shade700, width: isSelected ? 1.5 : 1.0),
// //           // boxShadow: isSelected ? [BoxShadow(color: primaryColor.withOpacity(0.1), blurRadius: 8, offset: const Offset(0, 4))] : [],
// //         ),
// //         child: Row(
// //           spacing: 8,
// //           children: [
// //             Icon(isSelected ? Icons.check_circle : Icons.circle_outlined, color: isSelected ? AppColors.primary : Colors.grey.shade700),
// //             Column(
// //               spacing: 2,
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               mainAxisAlignment: MainAxisAlignment.center,
// //               children: [
// //                 Text(
// //                   title,
// //                   style: TextStyle(fontSize: Get.height * 0.018, fontWeight: isSelected ? FontWeight.bold : FontWeight.w500),
// //                 ),
// //                 Text(
// //                   subtitle,
// //                   style: TextStyle(fontSize: Get.height * 0.018, fontWeight: isSelected ? FontWeight.bold : FontWeight.w500),
// //                 ),
// //               ],
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// //
// //   toggleOption(val) async {}
// // }
//
//
//
//
// working
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:receipt_sync/screens/onboarding_screens/trial_promo_page.dart';
import 'package:receipt_sync/utils/assets.dart';
import 'package:receipt_sync/utils/global.dart';
import '../../services/subsciption_service.dart';
import '../../utils/my_snackbars.dart';
import '../bottomNavBar/bottom_nav_screen.dart';

class TrialTimelinePage extends StatefulWidget {
  const TrialTimelinePage({super.key});

  @override
  State<TrialTimelinePage> createState() => _TrialTimelinePageState();
}

class _TrialTimelinePageState extends State<TrialTimelinePage> {
  String itemSelected = "4.99";

  // ProductDetails? getMonthlyProduct(List<ProductDetails> products) {
  //   try {
  //     return products.firstWhere((p) => p.id.contains('monthly'));
  //   } catch (_) {
  //     return null;
  //   }
  // }
  //
  // ProductDetails? getYearlyProduct(List<ProductDetails> products) {
  //   try {
  //     return products.firstWhere((p) => p.id.contains('annual') || p.id.contains('year'));
  //   } catch (_) {
  //     return null;
  //   }
  // }
  ProductDetails? getMonthlyProduct(List<ProductDetails> products) {
    try {
      return products.firstWhere(
            (p) => p.id.contains('monthly') && p.price != 'Free',
      );
    } catch (_) {
      return null;
    }
  }

  ProductDetails? getYearlyProduct(List<ProductDetails> products) {
    try {
      return products.firstWhere(
            (p) => (p.id.contains('annual') || p.id.contains('year')) && p.price != 'Free',
      );
    } catch (_) {
      return null;
    }
  }

  Widget stepItem({required IconData icon, required String title, required String subtitle, bool isLast = false, String? value}) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left column: icon circle + connector
          Column(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(color: Colors.deepPurple.shade50, shape: BoxShape.circle),
                child: Icon(icon, color: Colors.deepPurple, size: 22),
              ),
              if (!isLast) Container(width: 2, height: 40, margin: const EdgeInsets.only(top: 6), color: Colors.deepPurple.shade100),
            ],
          ),

          const SizedBox(width: 16),

          // Right column: texts
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(fontSize: Get.height * 0.02, fontWeight: FontWeight.w700, color: Colors.black87),
                ),
                const SizedBox(height: 6),
                if (value != null)
                  RichText(
                    text: TextSpan(
                      style: TextStyle(fontSize: Get.height * 0.018, color: Colors.black54),
                      children: [
                        TextSpan(text: "You'll be charged "),
                        TextSpan(
                          text: "\$${itemSelected}",
                          style: TextStyle(fontSize: Get.height * 0.018, color: Colors.black, fontWeight: FontWeight.bold),
                        ),
                        TextSpan(text: "/month on [date]. Cancel anytime before to avoid charges."),
                      ],
                    ),
                  )
                else
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: Get.height * 0.018, color: Colors.black54),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final subscriptionService = SubscriptionService.instance;
    final monthlyProduct = getMonthlyProduct(subscriptionService.products);
    final yearlyProduct = getYearlyProduct(subscriptionService.products);
    final selectedPrice = itemSelected == "monthly" ? monthlyProduct?.price : yearlyProduct?.price;

    return Scaffold(
      // Use SafeArea for nice top spacing on phones with notches
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // BackButton(),
                  SizedBox(),
                  // IconButton(
                  //   onPressed: () {
                  //     Get.to(() => TrialPromoPage());
                  //   },
                  //   icon: Icon(Icons.clear),
                  // ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(AppAssets.receipt1Img, height: Get.height * 0.2),

                    const SizedBox(height: 18),

                    // Title
                    Text(
                      'How your ReceiptSync\nfree trial works',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: Get.height * 0.03, fontWeight: FontWeight.bold, color: Colors.black87),
                    ),

                    const SizedBox(height: 15),

                    // Timeline card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
                      // decoration: BoxDecoration(
                      //   color: Colors.white,
                      //   borderRadius: BorderRadius.circular(16),
                      //   boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 12, offset: const Offset(0, 6))],
                      // ),
                      child: Column(
                        children: [
                          stepItem(icon: Icons.card_giftcard, title: 'Today', subtitle: 'Get unlimited access to all ReceiptSync features'),
                          const SizedBox(height: 6),
                          stepItem(icon: Icons.notifications, title: 'In 6 days', subtitle: 'Get a reminder your trial is about to end'),
                          const SizedBox(height: 6),
                          stepItem(
                            icon: Icons.credit_card,
                            title: 'In 7 days',
                            value: itemSelected,
                            subtitle: "You'll be charged \$${itemSelected}/month on [date]. Cancel anytime before to avoid charges.",
                            isLast: true,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: _component(
                            title: "Monthly",
                            subtitle: monthlyProduct != null ? "${monthlyProduct.price}" : "Loading...",
                            isSelected: itemSelected == "monthly",
                            onTap: () => setState(() => itemSelected = "monthly"),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _component(
                            title: "Yearly",
                            subtitle: yearlyProduct != null ? "${yearlyProduct.price}" : "Loading...",
                            isSelected: itemSelected == "yearly",
                            onTap: () => setState(() => itemSelected = "yearly"),
                          ),
                        ),
                      ],
                    ),

                    // Row(
                    //   spacing: 8,
                    //   children: [
                    //     Expanded(
                    //       child: _component(title: "Monthly", subtitle: "\$4.99/mon", isSelected: itemSelected == "4.99", onTap: () => setState(() => itemSelected = "4.99")),
                    //     ),
                    //     Expanded(
                    //       child: _component(title: "Yearly", subtitle: "\$2.99/mon", isSelected: itemSelected == "2.99", onTap: () => setState(() => itemSelected = "2.99")),
                    //     ),
                    //   ],
                    // ),
                    const SizedBox(height: 10),

                    // Continue CTA
                    // SizedBox(
                    //   width: double.infinity,
                    //   // height: 40,
                    //   child: FilledButton(
                    //     style: FilledButton.styleFrom(
                    //       backgroundColor: AppColors.primary,
                    //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                    //     ),
                    //     onPressed: () {
                    //       Get.offAll(() => BottomNavScreen());
                    //     },
                    //     child: Text(
                    //       'Continue',
                    //       style: TextStyle(fontSize: Get.height * 0.02, fontWeight: FontWeight.w600),
                    //     ),
                    //   ),
                    // ),
                    //
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                        ),
                        onPressed: () {
                          if (itemSelected == "monthly" && monthlyProduct != null) {
                            subscriptionService.subscribe(monthlyProduct);
                          } else if (itemSelected == "yearly" && yearlyProduct != null) {
                            subscriptionService.subscribe(yearlyProduct);
                          } else {
                            MySnackBar.errorSnackBar(title: "Failed", message: "Please select a plan");
                          }
                        },
                        child: Text(
                          'Continue',
                          style: TextStyle(fontSize: Get.height * 0.02, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // _component() {
  _component({required String title, required String subtitle, required bool isSelected, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isSelected ? AppColors.primary : Colors.grey.shade700, width: isSelected ? 1.5 : 1.0),
          // boxShadow: isSelected ? [BoxShadow(color: primaryColor.withOpacity(0.1), blurRadius: 8, offset: const Offset(0, 4))] : [],
        ),
        child: Row(
          spacing: 8,
          children: [
            Icon(isSelected ? Icons.check_circle : Icons.circle_outlined, color: isSelected ? AppColors.primary : Colors.grey.shade700),
            Column(
              spacing: 2,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: TextStyle(fontSize: Get.height * 0.018, fontWeight: isSelected ? FontWeight.bold : FontWeight.w500),
                ),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: Get.height * 0.018, fontWeight: isSelected ? FontWeight.bold : FontWeight.w500),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  toggleOption(val) async {}
}

// // in app purcashe
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:in_app_purchase/in_app_purchase.dart';
// import 'package:receipt_sync/utils/assets.dart';
// import 'package:receipt_sync/utils/global.dart';
// import '../../services/subsciption_service.dart';
// import '../bottomNavBar/bottom_nav_screen.dart';
//
// class TrialTimelinePage extends StatefulWidget {
//   const TrialTimelinePage({super.key});
//
//   @override
//   State<TrialTimelinePage> createState() => _TrialTimelinePageState();
// }
//
// class _TrialTimelinePageState extends State<TrialTimelinePage> {
//   String itemSelected = "monthly";
//
//   ProductDetails? getMonthlyProduct(List<ProductDetails> products) {
//     try {
//       return products.firstWhere((p) => p.id.contains('monthly'));
//     } catch (_) {
//       return null;
//     }
//   }
//
//   ProductDetails? getYearlyProduct(List<ProductDetails> products) {
//     try {
//       return products.firstWhere(
//             (p) => p.id.contains('annual') || p.id.contains('year'),
//       );
//     } catch (_) {
//       return null;
//     }
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     // Navigate ONLY after successful purchase
//     // SubscriptionService.instance.onPurchaseSuccess = () {
//     //   Get.offAll(() => BottomNavScreen());
//     // };
//   }
//
//   Widget stepItem({
//     required IconData icon,
//     required String title,
//     required String subtitle,
//     bool isLast = false,
//     String? value,
//   }) {
//     return IntrinsicHeight(
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Column(
//             children: [
//               Container(
//                 width: 46,
//                 height: 46,
//                 decoration: BoxDecoration(
//                   color: Colors.deepPurple.shade50,
//                   shape: BoxShape.circle,
//                 ),
//                 child: Icon(icon, color: Colors.deepPurple, size: 22),
//               ),
//               if (!isLast)
//                 Container(
//                   width: 2,
//                   height: 40,
//                   margin: const EdgeInsets.only(top: 6),
//                   color: Colors.deepPurple.shade100,
//                 ),
//             ],
//           ),
//           const SizedBox(width: 16),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: TextStyle(
//                     fontSize: Get.height * 0.02,
//                     fontWeight: FontWeight.w700,
//                   ),
//                 ),
//                 const SizedBox(height: 6),
//                 Text(
//                   subtitle,
//                   style: TextStyle(
//                     fontSize: Get.height * 0.018,
//                     color: Colors.black54,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final subscriptionService = SubscriptionService.instance;
//     final monthlyProduct = getMonthlyProduct(subscriptionService.products);
//     final yearlyProduct = getYearlyProduct(subscriptionService.products);
//
//     final selectedPrice = itemSelected == "monthly"
//         ? monthlyProduct?.price
//         : yearlyProduct?.price;
//
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Column(
//           children: [
//             Expanded(
//               child: SingleChildScrollView(
//                 padding:
//                 const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
//                 child: Column(
//                   children: [
//                     Image.asset(AppAssets.receipt1Img,
//                         height: Get.height * 0.2),
//
//                     const SizedBox(height: 18),
//
//                     Text(
//                       'How your ReceiptSync\nfree trial works',
//                       textAlign: TextAlign.center,
//                       style: TextStyle(
//                         fontSize: Get.height * 0.03,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//
//                     const SizedBox(height: 15),
//
//                     Column(
//                       children: [
//                         stepItem(
//                           icon: Icons.card_giftcard,
//                           title: 'Today',
//                           subtitle:
//                           'Get unlimited access to all ReceiptSync features',
//                         ),
//                         stepItem(
//                           icon: Icons.notifications,
//                           title: 'In 6 days',
//                           subtitle:
//                           'Get a reminder your trial is about to end',
//                         ),
//                         stepItem(
//                           icon: Icons.credit_card,
//                           title: 'In 7 days',
//                           subtitle: selectedPrice != null
//                               ? "You'll be charged $selectedPrice. Cancel anytime."
//                               : "Loading price...",
//                           isLast: true,
//                         ),
//                       ],
//                     ),
//
//                     const SizedBox(height: 10),
//
//                     Row(
//                       children: [
//                         Expanded(
//                           child: _component(
//                             title: "Monthly",
//                             subtitle: monthlyProduct != null
//                                 ? "${monthlyProduct.price}/month"
//                                 : "Loading...",
//                             isSelected: itemSelected == "monthly",
//                             onTap: () =>
//                                 setState(() => itemSelected = "monthly"),
//                           ),
//                         ),
//                         const SizedBox(width: 8),
//                         Expanded(
//                           child: _component(
//                             title: "Yearly",
//                             subtitle: yearlyProduct != null
//                                 ? "${yearlyProduct.price}/year"
//                                 : "Loading...",
//                             isSelected: itemSelected == "yearly",
//                             onTap: () =>
//                                 setState(() => itemSelected = "yearly"),
//                           ),
//                         ),
//                       ],
//                     ),
//
//                     const SizedBox(height: 10),
//
//                     SizedBox(
//                       width: double.infinity,
//                       child: FilledButton(
//                         style: FilledButton.styleFrom(
//                           backgroundColor: AppColors.primary,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(100),
//                           ),
//                         ),
//                         onPressed: () {
//                           if (itemSelected == "monthly" &&
//                               monthlyProduct != null) {
//                             subscriptionService.subscribe(monthlyProduct);
//                           } else if (itemSelected == "yearly" &&
//                               yearlyProduct != null) {
//                             subscriptionService.subscribe(yearlyProduct);
//                           } else {
//                             Get.snackbar(
//                               "Error",
//                               "Please select a plan",
//                             );
//                           }
//                         },
//                         child: Text(
//                           'Continue',
//                           style: TextStyle(
//                             fontSize: Get.height * 0.02,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ),
//                     ),
//
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   _component({
//     required String title,
//     required String subtitle,
//     required bool isSelected,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 200),
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(
//             color: isSelected ? AppColors.primary : Colors.grey,
//           ),
//         ),
//         child: Row(
//           children: [
//             Icon(
//               isSelected ? Icons.check_circle : Icons.circle_outlined,
//               color: isSelected ? AppColors.primary : Colors.grey,
//             ),
//             const SizedBox(width: 8),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(title),
//                 Text(subtitle),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
