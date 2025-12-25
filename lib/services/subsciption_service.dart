import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

class SubscriptionService {
  // Singleton
  SubscriptionService._privateConstructor();
  static final SubscriptionService instance = SubscriptionService._privateConstructor();

  final InAppPurchase _iap = InAppPurchase.instance;
  late StreamSubscription<List<PurchaseDetails>> _purchaseSub;

  List<ProductDetails> products = [];
  bool isPremiumUser = false;

  /// Product IDs (can use same string for both platforms if you want)
  /// Make sure these exist in Play Console & App Store Connect
  static const Set<String> productIds = {
    'IOS_ReceiptSync_Pro_monthly_9.99', // Android & iOS
    'IOS_ReceiptSync_Pro_Annual_39.99', // Android & iOS
  };

  /// Initialize IAP system
  Future<void> initialize() async {
    final bool available = await _iap.isAvailable();
    if (!available) {
      debugPrint('In-App Purchase is NOT available on this device.');
      return;
    }

    await _loadProducts();
    _listenToPurchases();
    await restorePurchases();
  }

  /// Load product details from store
  Future<void> _loadProducts() async {
    final ProductDetailsResponse response = await _iap.queryProductDetails(productIds);

    if (response.error != null) {
      debugPrint('Error fetching products: ${response.error!.message}');
    }

    if (response.productDetails.isEmpty) {
      debugPrint('No products found. Check product IDs & store configuration.');
    }

    products = response.productDetails;

    // Debug log to confirm products are loaded
    for (var p in products) {
      debugPrint('Loaded product: ${p.id} | ${p.title} | ${p.price}');
    }
  }

  /// Subscribe to a product
  void subscribe(ProductDetails product) {
    final PurchaseParam param = PurchaseParam(productDetails: product);

    // For subscriptions, always use buyNonConsumable
    _iap.buyNonConsumable(purchaseParam: param);
  }

  /// Listen to purchase updates
  void _listenToPurchases() {
    _purchaseSub = _iap.purchaseStream.listen(
      (purchases) {
        for (final purchase in purchases) {
          _handlePurchase(purchase);
        }
      },
      onError: (error) {
        debugPrint('Purchase Stream Error: $error');
      },
    );
  }

  /// Handle individual purchase
  Future<void> _handlePurchase(PurchaseDetails purchase) async {
    if (purchase.status == PurchaseStatus.purchased || purchase.status == PurchaseStatus.restored) {
      isPremiumUser = true;

      if (purchase.pendingCompletePurchase) {
        await _iap.completePurchase(purchase);
      }
      debugPrint('Purchase successful: ${purchase.productID}');
    } else if (purchase.status == PurchaseStatus.error) {
      debugPrint('Purchase error: ${purchase.error}');
    }
  }

  /// Restore previous purchases
  Future<void> restorePurchases() async {
    await _iap.restorePurchases();
  }

  /// Dispose listeners when not needed
  void dispose() {
    _purchaseSub.cancel();
  }
}
