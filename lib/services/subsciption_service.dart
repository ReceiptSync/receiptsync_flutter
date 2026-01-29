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
// //      if(kDebugMode)  print('In-App Purchase is NOT available on this device.');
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
// //    if(kDebugMode)  print('Requested Product IDs: $_productIds');
// //    if(kDebugMode)  print('Found Products: ${response.productDetails.length}');
// //    if(kDebugMode)  print('Not Found IDs: ${response.notFoundIDs}');
// //
// //     if (response.error != null) {
// //      if(kDebugMode)  print('Error fetching products: ${response.error!.message}');
// //     }
// //
// //     if (response.productDetails.isEmpty) {
// //      if(kDebugMode)  print('No products found. Check Play Console / App Store setup.');
// //     }
// //
// //     products = response.productDetails;
// //
// //     for (var p in products) {
// //      if(kDebugMode)  print('Loaded product: ${p.id} | ${p.title} | ${p.price}');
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
// //        if(kDebugMode)  print('Purchase Stream Error: $error');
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
// //   //    if(kDebugMode)  print('Purchase successful: ${purchase.productID}');
// //   //   } else if (purchase.status == PurchaseStatus.error) {
// //   //    if(kDebugMode)  print('Purchase error: ${purchase.error}');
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
// //      if(kDebugMode)  print('Purchase successful: ${purchase.productID}');
// //
// //       // Navigate to BottomNavScreen after successful purchase
// //       Get.offAll(() => BottomNavScreen());
// //     } else if (purchase.status == PurchaseStatus.error || purchase.status == PurchaseStatus.canceled) {
// //      if(kDebugMode)  print('Purchase error: ${purchase.error ?? 'User canceled'}');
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

import 'package:flutter/foundation.dart';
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

  bool _initialized = false;

  static const _androidIds = {'receiptsync_pro_monthly', 'receiptsync_pro_annual'};
  static const _iosIds = {'monthly_plan', 'yearly_plan'};

  Set<String> get _productIds => Platform.isAndroid ? _androidIds : _iosIds;

  // 🔥 Initialize ONLY ONCE
  Future<void> initialize() async {
    if (_initialized) return;

    if (!await _iap.isAvailable()) return;

    _initialized = true;

    _sub = _iap.purchaseStream.listen(
      (purchases) {
       if(kDebugMode)  print("📦 iOS PURCHASE CALLBACK RECEIVED: ${purchases.length}");
        _handlePurchase(purchases);
      },
      onError: (error) {
       if(kDebugMode)  print("❌ Purchase stream error: $error");
        isPurchasing.value = false;
      },
    );

    final response = await _iap.queryProductDetails(_productIds);
    products = response.productDetails;
  }

  // 🔥 Do NOT restore on app launch
  Future<void> restorePurchases() async {
    await _iap.restorePurchases();
  }

  // 🔥 Do NOT await buy call
  void subscribe(ProductDetails product) {
    isPurchasing.value = true;

    final param = PurchaseParam(productDetails: product);
    _iap.buyNonConsumable(purchaseParam: param);

    // 🔥 Failsafe: reset loader if Apple sheet is closed silently
    Future.delayed(const Duration(seconds: 5), () {
      if (isPurchasing.value) {
       if(kDebugMode)  print("⚠️ StoreKit timeout — resetting loader");
        isPurchasing.value = false;
      }
    });
  }

  // 🔥 Purchase handler
  Future<void> _handlePurchase(List<PurchaseDetails> purchases) async {
   if(kDebugMode)  print("handle purchase called");
   if(kDebugMode)  print(purchases.length);
    for (final purchase in purchases) {
     if(kDebugMode)  print(purchase.status);
      if (purchase.status == PurchaseStatus.pending) continue;

      if (purchase.status == PurchaseStatus.error || purchase.status == PurchaseStatus.canceled) {
        isPurchasing.value = false;
        continue;
      }

      if (purchase.status == PurchaseStatus.purchased || purchase.status == PurchaseStatus.restored) {
        final purchaseDate = DateTime.fromMillisecondsSinceEpoch(int.parse(purchase.transactionDate!));

        final success = await _controller.saveSubscription(
          productId: purchase.productID,
          planType: purchase.productID.contains("annual") || purchase.productID.contains("yearly") ? "annual" : "monthly",
          receipt: purchase.verificationData.localVerificationData,
          purchaseDate: purchaseDate,
        );

        if (success && purchase.pendingCompletePurchase) {
          _iap.completePurchase(purchase);
        }

        if (success) {
          isPurchasing.value = false;
          Get.offAll(() => BottomNavScreen());
        }
      }
    }
  }

  void dispose() {
    _sub?.cancel();
    _initialized = false;
  }
}
