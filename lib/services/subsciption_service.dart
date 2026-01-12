// // import 'dart:async';
// // import 'dart:io';
// // import 'package:flutter/foundation.dart';
// // import 'package:flutter/material.dart';
// // import 'package:get/get.dart';
// // import 'package:get/get_core/src/get_main.dart';
// // import 'package:in_app_purchase/in_app_purchase.dart';
// // import '../screens/bottomNavBar/bottom_nav_screen.dart';
// // import '../utils/my_snackbars.dart';
// //
// // class SubscriptionService {
// //   SubscriptionService._privateConstructor();
// //   static final SubscriptionService instance = SubscriptionService._privateConstructor();
// //
// //   final InAppPurchase _iap = InAppPurchase.instance;
// //   late StreamSubscription<List<PurchaseDetails>> _purchaseSub;
// //
// //   List<ProductDetails> products = [];
// //   bool isPremiumUser = false;
// //
// //   // PRODUCT IDS
// //   // Android product IDs (Play Console)
// //   static const Set<String> _androidProductIds = {'receiptsync_pro_monthly', 'receiptsync_pro_annual'};
// //
// //   // iOS product IDs (App Store Connect)
// //   static const Set<String> _iosProductIds = {'IOS_ReceiptSync_Pro_monthly_9.99', 'IOS_ReceiptSync_Pro_Annual_39.99'};
// //
// //   // Get correct product IDs based on platform
// //   Set<String> get _productIds {
// //     if (Platform.isAndroid) {
// //       return _androidProductIds;
// //     } else if (Platform.isIOS) {
// //       return _iosProductIds;
// //     }
// //     return {};
// //   }
// //
// //   //INITIALIZE
// //
// //   Future<void> initialize() async {
// //     final bool available = await _iap.isAvailable();
// //     if (!available) {
// //       debugPrint('In-App Purchase is NOT available on this device.');
// //       return;
// //     }
// //
// //     _listenToPurchases();
// //     await _loadProducts();
// //     await restorePurchases();
// //   }
// //
// //   // LOAD PRODUCTS
// //   Future<void> _loadProducts() async {
// //     final ProductDetailsResponse response = await _iap.queryProductDetails(_productIds);
// //
// //     debugPrint('Requested Product IDs: $_productIds');
// //     debugPrint('Found Products: ${response.productDetails.length}');
// //     debugPrint('Not Found IDs: ${response.notFoundIDs}');
// //
// //     if (response.error != null) {
// //       debugPrint('Error fetching products: ${response.error!.message}');
// //     }
// //
// //     if (response.productDetails.isEmpty) {
// //       debugPrint('No products found. Check Play Console / App Store setup.');
// //     }
// //
// //     products = response.productDetails;
// //
// //     for (var p in products) {
// //       debugPrint('Loaded product: ${p.id} | ${p.title} | ${p.price}');
// //     }
// //   }
// //
// //   // SUBSCRIBE
// //   void subscribe(ProductDetails product) {
// //     final PurchaseParam param = PurchaseParam(productDetails: product);
// //
// //     _iap.buyNonConsumable(purchaseParam: param);
// //   }
// //
// //   // PURCHASE LISTENER
// //   void _listenToPurchases() {
// //     _purchaseSub = _iap.purchaseStream.listen(
// //       (purchases) {
// //         for (final purchase in purchases) {
// //           _handlePurchase(purchase);
// //         }
// //       },
// //       onError: (error) {
// //         debugPrint('Purchase Stream Error: $error');
// //       },
// //     );
// //   }
// //
// //   //HANDLE PURCHASE
// //
// //   // Future<void> _handlePurchase(PurchaseDetails purchase) async {
// //   //   if (purchase.status == PurchaseStatus.purchased ||
// //   //       purchase.status == PurchaseStatus.restored) {
// //   //     isPremiumUser = true;
// //   //
// //   //     if (purchase.pendingCompletePurchase) {
// //   //       await _iap.completePurchase(purchase);
// //   //     }
// //   //
// //   //     debugPrint('Purchase successful: ${purchase.productID}');
// //   //   } else if (purchase.status == PurchaseStatus.error) {
// //   //     debugPrint('Purchase error: ${purchase.error}');
// //   //   }
// //   // }
// //   Future<void> _handlePurchase(PurchaseDetails purchase) async {
// //     final subscriptionService = SubscriptionService.instance;
// //
// //     if (purchase.status == PurchaseStatus.purchased || purchase.status == PurchaseStatus.restored) {
// //       isPremiumUser = true;
// //
// //       if (purchase.pendingCompletePurchase) {
// //         await _iap.completePurchase(purchase);
// //       }
// //
// //       debugPrint('Purchase successful: ${purchase.productID}');
// //
// //       // Navigate to BottomNavScreen after successful purchase
// //       Get.offAll(() => BottomNavScreen());
// //     } else if (purchase.status == PurchaseStatus.error || purchase.status == PurchaseStatus.canceled) {
// //       debugPrint('Purchase error: ${purchase.error ?? 'User canceled'}');
// //
// //       MySnackBar.errorSnackBar(title: "Purchase Failed", message: purchase.error?.message ?? "You did not complete the purchase");
// //     }
// //   }
// //
// //   // RESTORE PURCHASES
// //   Future<void> restorePurchases() async {
// //     await _iap.restorePurchases();
// //   }
// //
// //   void dispose() {
// //     _purchaseSub.cancel();
// //   }
// // }

////// new working code
import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

import '../controllers/subscription_controller.dart';
import '../screens/bottomNavBar/bottom_nav_screen.dart';

class SubscriptionService {
  SubscriptionService._();
  static final SubscriptionService instance = SubscriptionService._();

  final InAppPurchase _iap = InAppPurchase.instance;
  final SubscriptionController _controller = Get.put(SubscriptionController());

  StreamSubscription<List<PurchaseDetails>>? _sub;
  RxBool isPurchasing = false.obs;
  List<ProductDetails> products = [];

  static const _androidIds = {'receiptsync_pro_monthly', 'receiptsync_pro_annual'};
  static const _iosIds = {'monthly_plan', 'yearly_plan'};

  Set<String> get _productIds => Platform.isAndroid ? _androidIds : _iosIds;

  Future<void> initialize() async {
    if (!await _iap.isAvailable()) return;

    _sub = _iap.purchaseStream.listen(_handlePurchase);

    final response = await _iap.queryProductDetails(_productIds);
    products = response.productDetails;

    await _iap.restorePurchases();
    await _loadProducts();
  }

  Future<void> _loadProducts() async {
    final response = await _iap.queryProductDetails(_productIds);

    products = response.productDetails;

    for (var p in products) {
      debugPrint('Loaded product: ${p.id} | ${p.title} | ${p.price}');
    }
  }

  void subscribe(ProductDetails product) async {
    isPurchasing.value = true;
    await _iap.buyNonConsumable(purchaseParam: PurchaseParam(productDetails: product));
  }

  // Future<void> _handlePurchase(List<PurchaseDetails> purchases) async {
  //   for (final purchase in purchases) {
  //     if (purchase.status == PurchaseStatus.pending) return;
  //
  //     if (purchase.status == PurchaseStatus.purchased ||
  //         purchase.status == PurchaseStatus.restored) {
  //       final purchaseDate =
  //       DateTime.fromMillisecondsSinceEpoch(int.parse(purchase.transactionDate!));
  //
  //       final success = await _controller.saveSubscription(
  //         productId: purchase.productID,
  //         planType: purchase.productID.contains("annual") ? "annual" : "monthly",
  //         receipt: purchase.verificationData.localVerificationData,
  //         purchaseDate: purchaseDate,
  //       );
  //
  //       if (success && purchase.pendingCompletePurchase) {
  //         await _iap.completePurchase(purchase);
  //       }
  //     }
  //   }
  // }
  // Future<void> _handlePurchase(List<PurchaseDetails> purchases) async {
  //   for (final purchase in purchases) {
  //
  //     if (purchase.status == PurchaseStatus.pending) return;
  //
  //     if (purchase.status == PurchaseStatus.purchased ||
  //         purchase.status == PurchaseStatus.restored) {
  //
  //       final purchaseDate = DateTime.fromMillisecondsSinceEpoch(
  //         int.parse(purchase.transactionDate!),
  //       );
  //
  //       final success = await _controller.saveSubscription(
  //         productId: purchase.productID,
  //         planType: purchase.productID.contains("annual") ? "annual" : "monthly",
  //         receipt: purchase.verificationData.localVerificationData,
  //         purchaseDate: purchaseDate,
  //       );
  //
  //       if (success) {
  //         if (purchase.pendingCompletePurchase) {
  //           await _iap.completePurchase(purchase);
  //         }
  //
  //         // 🔥 Navigate ONLY ONCE after success
  //         Get.offAll(() => BottomNavScreen());
  //       }
  //     }
  //   }
  // }
  Future<void> _handlePurchase(List<PurchaseDetails> purchases) async {
    for (final purchase in purchases) {

      // Ignore pending, but keep listening
      if (purchase.status == PurchaseStatus.pending) continue;

      // Stop loader on error or cancel
      if (purchase.status == PurchaseStatus.error ||
          purchase.status == PurchaseStatus.canceled) {
        isPurchasing.value = false;
        continue;
      }

      // Handle success
      if (purchase.status == PurchaseStatus.purchased ||
          purchase.status == PurchaseStatus.restored) {

        final purchaseDate = DateTime.fromMillisecondsSinceEpoch(
          int.parse(purchase.transactionDate!),
        );

        final success = await _controller.saveSubscription(
          productId: purchase.productID,
          planType: purchase.productID.contains("annual") ||
              purchase.productID.contains("yearly")
              ? "annual"
              : "monthly",
          receipt: purchase.verificationData.localVerificationData,
          purchaseDate: purchaseDate,
        );

        if (success && purchase.pendingCompletePurchase) {
          await _iap.completePurchase(purchase);
        }

        if (success) {
          isPurchasing.value = false;
          Get.offAll(() => BottomNavScreen());
        }
      }
    }
  }

}
