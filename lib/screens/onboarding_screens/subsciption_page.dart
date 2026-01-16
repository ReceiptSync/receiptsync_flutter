import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../network/api_constant.dart';
import '../../services/subsciption_service.dart';
import '../../utils/global.dart';
import '../../utils/my_snackbars.dart';
import '../../utils/screen_tracker.dart';

class SubsciptionPage extends StatefulWidget {
  bool canPop;
  SubsciptionPage({super.key, required this.canPop});

  @override
  State<SubsciptionPage> createState() => _SubsciptionPageState();
}

class _SubsciptionPageState extends State<SubsciptionPage> {
  String itemSelected = "4.99";

  @override
  void initState() {
    ScreenTracker.start(Get.currentRoute);
    super.initState();
    itemSelected = "yearly";
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    await SubscriptionService.instance.initialize();
    setState(() {});
  }

  ProductDetails? getMonthlyProduct(List<ProductDetails> products) {
    try {
      return products.firstWhere((p) => p.id.contains('monthly') && p.price != 'Free');
    } catch (_) {
      return null;
    }
  }

  ProductDetails? getYearlyProduct(List<ProductDetails> products) {
    try {
      return products.firstWhere((p) => (p.id.contains('annual') || p.id.contains('year')) && p.price != 'Free');
    } catch (_) {
      return null;
    }
  }
  @override
  void dispose() {
    ScreenTracker.stop(Get.currentRoute);
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final subscriptionService = SubscriptionService.instance;
    final monthlyProduct = getMonthlyProduct(subscriptionService.products);
    final yearlyProduct = getYearlyProduct(subscriptionService.products);
    final selectedPrice = itemSelected == "monthly" ? monthlyProduct?.price : yearlyProduct?.price;
    String getBillingText() {
      if (itemSelected == "monthly" && monthlyProduct != null) {
        return "You'll be charged ${monthlyProduct.price}/month on [date]. Cancel anytime before to avoid charges.";
      }
      if (itemSelected == "yearly" && yearlyProduct != null) {
        return "You'll be charged ${yearlyProduct.price}/year on [date]. Cancel anytime before to avoid charges.";
      }
      return "";
    }

    return PopScope(
      canPop: widget.canPop,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      if(widget.canPop)
                        Row(
                          children: [
                            BackButton(),
                          ],
                        )
                        else
                      SizedBox(height: Get.height * 0.065),
                      // Title
                      Text(
                        'Unlock ReceiptSync to \n reach your goals faster.',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: Get.height * 0.036, fontWeight: FontWeight.bold, color: Colors.black87),
                      ),

                      const SizedBox(height: 5),

                      // Timeline card
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),

                        child: Column(
                          children: [
                            stepItem(
                              // icon: Icons.check_circle,
                              title: 'Easy receipt scanning',
                              subtitle: 'Track your expenses with just a picture',
                            ),
                            const SizedBox(height: 6),
                            stepItem(
                              // icon: Icons.check_circle_outline,
                              title: 'Sync with Google Sheets',
                              subtitle: 'All your data automatically organized',
                            ),
                            const SizedBox(height: 6),
                            stepItem(
                              // icon: Icons.credit_card,
                              title: 'Smart expenses insights',
                              subtitle: 'Stay on track with personalized analytics and reminders',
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
                              badge: "3 DAYS FREE",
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
                              badge: "3 DAYS FREE",
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 18.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Icon(Icons.check_circle, color: Colors.black, size: Get.height * 0.028),

                            const SizedBox(width: 8),

                            Text(
                              "No Commitment - Cancel Anytime",
                              style: TextStyle(color: Colors.black, fontSize: Get.height * 0.019, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 10),
                      Obx(() {
                        return SizedBox(
                          width: double.infinity,
                          child: FilledButton(
                            style: FilledButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                            ),
                            onPressed: SubscriptionService.instance.isPurchasing.value
                                ? null
                                : () {
                                    if (itemSelected == "monthly" && monthlyProduct != null) {
                                      subscriptionService.subscribe(monthlyProduct);
                                    } else if (itemSelected == "yearly" && yearlyProduct != null) {
                                      subscriptionService.subscribe(yearlyProduct);
                                    } else {
                                      MySnackBar.errorSnackBar(title: "Failed", message: "Please select a plan");
                                    }
                                  },
                            child: SubscriptionService.instance.isPurchasing.value
                                ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                                : Text(
                              widget.canPop ? 'Subscribe' : 'Start My Journey',
                                    style: TextStyle(fontSize: Get.height * 0.02, fontWeight: FontWeight.w600),
                                  ),
                          ),
                        );
                      }),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Just ${SubscriptionService.instance.products.firstWhereOrNull((e) => e.id.contains('monthly'))?.price ?? "0"}  per month",
                            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      Wrap(
                        alignment: WrapAlignment.center,
                        children: [
                          Text("By continuing, you agree to Apple’s Standard EULA and our ", style: TextStyle(fontSize: 13, color: Colors.grey.shade700)),
                          GestureDetector(
                            onTap: () {
                              launchUrl(Uri.parse(urlPrivacy));
                            },
                            child: Text(
                              "Privacy Policy",
                              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Colors.blue.shade700, decorationColor: Colors.blue.shade700, decoration: TextDecoration.underline),
                            ),
                          ),
                          Text(".", style: TextStyle(fontSize: 13, color: Colors.grey.shade700)),
                        ],
                      ),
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

  // _component({required String title, required String subtitle, required bool isSelected, required VoidCallback onTap}) {
  //   return GestureDetector(
  //     onTap: onTap,
  //     child: AnimatedContainer(
  //       duration: const Duration(milliseconds: 200),
  //       curve: Curves.easeInOut,
  //       padding: const EdgeInsets.all(16),
  //       decoration: BoxDecoration(
  //         color: Colors.white,
  //         borderRadius: BorderRadius.circular(12),
  //         border: Border.all(color: isSelected ? AppColors.primary : Colors.grey.shade700, width: isSelected ? 1.5 : 1.0),
  //         // boxShadow: isSelected ? [BoxShadow(color: primaryColor.withOpacity(0.1), blurRadius: 8, offset: const Offset(0, 4))] : [],
  //       ),
  //       child: Row(
  //         spacing: 8,
  //         children: [
  //           Icon(isSelected ? Icons.check_circle : Icons.circle_outlined, color: isSelected ? AppColors.primary : Colors.grey.shade700),
  //           Column(
  //             spacing: 2,
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             mainAxisAlignment: MainAxisAlignment.center,
  //             children: [
  //               Text(
  //                 title,
  //                 style: TextStyle(fontSize: Get.height * 0.018, fontWeight: isSelected ? FontWeight.bold : FontWeight.w500),
  //               ),
  //               Text(
  //                 subtitle,
  //                 style: TextStyle(fontSize: Get.height * 0.018, fontWeight: isSelected ? FontWeight.bold : FontWeight.w500),
  //               ),
  //             ],
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }
  _component({
    required String title,
    required String subtitle,
    required bool isSelected,
    required VoidCallback onTap,
    String? badge, // optional badge
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Main container
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOut,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: isSelected ? AppColors.primary : Colors.grey.shade700, width: isSelected ? 1.5 : 1.0),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(isSelected ? Icons.check_circle : Icons.circle_outlined, color: isSelected ? AppColors.primary : Colors.grey.shade700),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        title,
                        style: TextStyle(fontSize: Get.height * 0.018, fontWeight: isSelected ? FontWeight.bold : FontWeight.w500),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: TextStyle(fontSize: Get.height * 0.018, fontWeight: isSelected ? FontWeight.bold : FontWeight.w500),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Badge positioned at top center
          if (badge != null)
            Positioned(
              top: -10,
              right: 10,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: Colors.blue, borderRadius: BorderRadius.circular(10)),
                child: Text(
                  badge,
                  style: TextStyle(fontSize: Get.height * 0.015, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget stepItem({
    // required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 46,
            height: 46,
            alignment: Alignment.topCenter,

            child: Text(
              "✓",
              style: TextStyle(
                color: Colors.black,
                fontSize: Get.height * 0.05, // visually matches icon size
                fontWeight: FontWeight.w500,
                height: 1,
              ),
            ),
          ),

          const SizedBox(width: 8),

          // Texts (unchanged)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(fontSize: Get.height * 0.023, fontWeight: FontWeight.bold, color: Colors.black87),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: Get.height * 0.018, color: Colors.black54),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
