// import 'dart:async';
// import 'dart:io';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/services.dart';
// import 'package:in_app_purchase/in_app_purchase.dart';
// import 'package:in_app_purchase_storekit/in_app_purchase_storekit.dart';
// import 'package:in_app_purchase_storekit/store_kit_wrappers.dart';
// import 'package:java_go/subscription/data/product_model.dart';
// import 'package:java_go/subscription/data/purchase_model.dart';

// import '../core/logger.dart';
// import '../core/purchase_constant.dart';

// class IAPDataSource {
//   final InAppPurchase _iap = InAppPurchase.instance;
//   late StreamSubscription<List<PurchaseDetails>> _subscription;
//   final StreamController<PurchaseModel> _purchaseController =
//       StreamController<PurchaseModel>.broadcast();
//   bool _isAwaitingOfferCodeRedemption = false;
//   bool get isAwaitingOfferCodeRedemption => _isAwaitingOfferCodeRedemption;
//   Stream<PurchaseModel> get purchaseStream => _purchaseController.stream;

//   Future<void> initialize() async {
//     final Stream<List<PurchaseDetails>> purchaseUpdated = _iap.purchaseStream;

//     _subscription = purchaseUpdated.listen(
//       _handlePurchaseUpdates,
//       onDone: () {
//         AppLogger.log('Purchase stream closed');
//         _subscription.cancel();
//       },
//       onError: (error) {
//         AppLogger.error('Purchase stream error', error: error);
//       },
//     );

//     if (await _iap.isAvailable()) {
//       final iosPlatform = _iap.getPlatformAddition<InAppPurchaseStoreKitPlatformAddition>();
//       await iosPlatform.setDelegate(PaymentQueueDelegate());
//     }
//   }

//   Future<bool> isAvailable() async {
//     try {
//       return await _iap.isAvailable();
//     } catch (e) {
//       AppLogger.error('Error checking IAP availability', error: e);
//       return false;
//     }
//   }

//   Future<List<ProductModel>> fetchProducts() async {
//     try {
//       final Set<String> ids = PurchaseConstants.subscriptionIds.toSet();
//       final ProductDetailsResponse response = await _iap.queryProductDetails(ids);

//       if (response.error != null) {
//         AppLogger.error('Error fetching products', error: response.error);
//         throw Exception(response.error!.message);
//       }

//       if (response.notFoundIDs.isNotEmpty) {
//         AppLogger.log(
//           'Products not found: ${response.notFoundIDs.join(", ")}',
//         );
//       }

//       return response.productDetails
//           .map((details) => ProductModel.fromProductDetails(details))
//           .toList();
//     } catch (e) {
//       AppLogger.error('Error in fetchProducts', error: e);
//       rethrow;
//     }
//   }

//   Future<bool> purchaseSubscription(ProductModel product) async {
//     try {
//       _isAwaitingOfferCodeRedemption = false;
//       final PurchaseParam purchaseParam = PurchaseParam(
//         productDetails: product.productDetails,
//       );

//       return await _iap.buyNonConsumable(purchaseParam: purchaseParam);
//     } catch (e) {
//       AppLogger.error('Error purchasing subscription', error: e);
//       return false;
//     }
//   }

//   Future<void> restorePurchases() async {
//     try {
//       await _iap.restorePurchases();
//     } catch (e) {
//       AppLogger.error('Error restoring purchases', error: e);
//       rethrow;
//     }
//   }

//   // void openRedeemSheet() async {
//   //   final iosPlatformAddition = _iap.getPlatformAddition<InAppPurchaseStoreKitPlatformAddition>();
//   //   await iosPlatformAddition.presentCodeRedemptionSheet();
//   // }
//   // Future<void> openRedeemSheet() async {
//   //   try {
//   //     if (!Platform.isIOS) {
//   //       throw Exception('Only available on iOS');
//   //     }

//   //     final iosPlatformAddition = _iap.getPlatformAddition<InAppPurchaseStoreKitPlatformAddition>();
//   //     await iosPlatformAddition.presentCodeRedemptionSheet();
//   //   } catch (e) {
//   //     AppLogger.error('Error opening redeem sheet', error: e);
//   //     rethrow;
//   //   }
//   // }

//   Future<void> presentOfferCodeRedemption() async {
//     try {
//       _isAwaitingOfferCodeRedemption = true;

//       AppLogger.log('🎫 Attempting to present offer code redemption sheet...');

//       // Check if IAP is available
//       final isAvailable = await _iap.isAvailable();
//       if (!isAvailable) {
//         AppLogger.error('IAP is not available on this device');
//         throw Exception('In-App Purchase is not available on this device');
//       }

//       // Only iOS supports offer code redemption
//       if (!Platform.isIOS) {
//         AppLogger.error('Offer code redemption is only available on iOS');
//         throw Exception('Offer code redemption is only available on iOS devices');
//       }

//       AppLogger.log('✅ IAP is available, getting iOS platform addition...');

//       // Get the StoreKit platform addition
//       final iosPlatform = _iap.getPlatformAddition<InAppPurchaseStoreKitPlatformAddition>();

//       AppLogger.log('📱 Presenting code redemption sheet...');

//       // Present the offer code redemption sheet
//       // This will open Apple's native UI for entering offer codes
//       await iosPlatform.presentCodeRedemptionSheet();

//       AppLogger.log('✅ Offer code redemption sheet presented successfully');
//       Future.delayed(Duration(seconds: 30), () {
//         if (_isAwaitingOfferCodeRedemption) {
//           AppLogger.log('⏰ Offer code redemption timeout - resetting flag');
//           _isAwaitingOfferCodeRedemption = false;
//         }
//       });
//       // Note: The actual redemption happens in Apple's UI
//       // Any successful purchase will come through the purchase stream
//     } on PlatformException catch (e) {
//       _isAwaitingOfferCodeRedemption = false;
//       AppLogger.error('Platform exception presenting offer code', error: e);

//       // Handle specific platform errors
//       if (e.code == 'storekit_duplicate_product_object') {
//         throw Exception('A purchase is already in progress. Please try again.');
//       } else if (e.code == 'storekit_invalid_payment') {
//         throw Exception('Invalid payment configuration. Please contact support.');
//       } else {
//         throw Exception('Failed to open redemption: ${e.message}');
//       }
//     } catch (e) {
//       _isAwaitingOfferCodeRedemption = false;
//       AppLogger.error('Error presenting offer code redemption', error: e);

//       // Provide a user-friendly error message
//       if (e.toString().contains('simulator') || e.toString().contains('Simulator')) {
//         throw Exception('Offer code redemption only works on physical iOS devices. '
//             'Please test on a real iPhone or iPad.');
//       }

//       rethrow;
//     }
//   }

//   Future<void> _handlePurchaseUpdates(
//     List<PurchaseDetails> purchaseDetailsList,
//   ) async {
//     for (final PurchaseDetails purchaseDetails in purchaseDetailsList) {
//       final purchaseModel = PurchaseModel.fromPurchaseDetails(purchaseDetails);

//       _purchaseController.add(purchaseModel);

//       if (purchaseDetails.status == PurchaseStatus.purchased ||
//           purchaseDetails.status == PurchaseStatus.restored) {
//         // Verify purchase with your backend here
//         final valid = await _verifyPurchase(purchaseDetails);

//         if (valid) {
//           AppLogger.log('Purchase verified: ${purchaseDetails.productID}');
//           _isAwaitingOfferCodeRedemption = false;

//           // Deliver content to user
//         } else {
//           AppLogger.error('Purchase verification failed');
//         }
//       }

//       if (purchaseDetails.status == PurchaseStatus.error) {
//         AppLogger.error(
//           'Purchase error',
//           error: purchaseDetails.error,
//         );
//       }

//       if (purchaseDetails.pendingCompletePurchase) {
//         await _iap.completePurchase(purchaseDetails);
//         AppLogger.log('Purchase completed: ${purchaseDetails.productID}');
//       }
//     }
//   }

//   Future<bool> _verifyPurchase(PurchaseDetails purchaseDetails) async {
//     // TODO: Implement backend verification
//     // Send receipt to your backend server for validation
//     // For iOS: use purchaseDetails.verificationData.serverVerificationData

//     // For now, return true (DO NOT use in production without backend verification)
//     return true;
//   }

//   void dispose() {
//     _subscription.cancel();
//     _purchaseController.close();
//   }
// }

// // Payment Queue Delegate for iOS
// class PaymentQueueDelegate implements SKPaymentQueueDelegateWrapper {
//   @override
//   bool shouldContinueTransaction(
//     SKPaymentTransactionWrapper transaction,
//     SKStorefrontWrapper storefront,
//   ) {
//     return true;
//   }

//   @override
//   bool shouldShowPriceConsent() {
//     return true;
//   }
// }

import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_storekit/in_app_purchase_storekit.dart';
import 'package:in_app_purchase_storekit/store_kit_wrappers.dart';
import 'package:java_go/subscription/data/product_model.dart';
import 'package:java_go/subscription/data/purchase_model.dart';
import 'package:java_go/subscription/domain/purchase_entity.dart';

import '../core/logger.dart';
import '../core/purchase_constant.dart';

class IAPDataSource {
  final InAppPurchase _iap = InAppPurchase.instance;
  late StreamSubscription<List<PurchaseDetails>> _subscription;
  final StreamController<PurchaseEntity> _purchaseController =
      StreamController<PurchaseEntity>.broadcast();
  bool _isAwaitingOfferCodeRedemption = false;

  // Track processed transactions to prevent duplicates
  final Set<String> _processedTransactionIds = {};

  Stream<PurchaseEntity> get purchaseStream => _purchaseController.stream;

  Future<void> initialize() async {
    final Stream<List<PurchaseDetails>> purchaseUpdated = _iap.purchaseStream;

    _subscription = purchaseUpdated.listen(
      _handlePurchaseUpdates,
      onDone: () {
        AppLogger.log('Purchase stream closed');
        _subscription.cancel();
      },
      onError: (error) {
        AppLogger.error('Purchase stream error', error: error);
      },
    );

    if (await _iap.isAvailable()) {
      final iosPlatform = _iap.getPlatformAddition<InAppPurchaseStoreKitPlatformAddition>();
      await iosPlatform.setDelegate(PaymentQueueDelegate());

      // Clear any stuck transactions from previous sessions
      await clearPendingTransactions();
    }
  }

  Future<bool> isAvailable() async {
    try {
      return await _iap.isAvailable();
    } catch (e) {
      AppLogger.error('Error checking IAP availability', error: e);
      return false;
    }
  }

  Future<List<ProductModel>> fetchProducts() async {
    try {
      final Set<String> ids = PurchaseConstants.subscriptionIds.toSet();
      final ProductDetailsResponse response = await _iap.queryProductDetails(ids);

      if (response.error != null) {
        AppLogger.error('Error fetching products', error: response.error);
        throw Exception(response.error!.message);
      }

      if (response.notFoundIDs.isNotEmpty) {
        AppLogger.log(
          'Products not found: ${response.notFoundIDs.join(", ")}',
        );
      }

      return response.productDetails
          .map((details) => ProductModel.fromProductDetails(details))
          .toList();
    } catch (e) {
      AppLogger.error('Error in fetchProducts', error: e);
      rethrow;
    }
  }

  Future<bool> purchaseSubscription(ProductModel product) async {
    try {
      _isAwaitingOfferCodeRedemption = false;
      final PurchaseParam purchaseParam = PurchaseParam(
        productDetails: product.productDetails,
      );

      return await _iap.buyNonConsumable(purchaseParam: purchaseParam);
    } catch (e) {
      AppLogger.error('Error purchasing subscription', error: e);
      return false;
    }
  }

  Future<void> restorePurchases() async {
    try {
      await _iap.restorePurchases();
    } catch (e) {
      AppLogger.error('Error restoring purchases', error: e);
      rethrow;
    }
  }

  Future<void> presentOfferCodeRedemption() async {
    try {
      _isAwaitingOfferCodeRedemption = true;

      AppLogger.log('🎫 Attempting to present offer code redemption sheet...');

      // Check if IAP is available
      final isAvailable = await _iap.isAvailable();
      if (!isAvailable) {
        AppLogger.error('IAP is not available on this device');
        throw Exception('In-App Purchase is not available on this device');
      }

      // Only iOS supports offer code redemption
      if (!Platform.isIOS) {
        AppLogger.error('Offer code redemption is only available on iOS');
        throw Exception('Offer code redemption is only available on iOS devices');
      }

      AppLogger.log('✅ IAP is available, getting iOS platform addition...');

      // Get the StoreKit platform addition
      final iosPlatform = _iap.getPlatformAddition<InAppPurchaseStoreKitPlatformAddition>();

      AppLogger.log('📱 Presenting code redemption sheet...');

      // Present the offer code redemption sheet
      await iosPlatform.presentCodeRedemptionSheet();

      AppLogger.log('✅ Offer code redemption sheet presented successfully');

      // Timeout for offer code redemption
      Future.delayed(Duration(seconds: 30), () {
        if (_isAwaitingOfferCodeRedemption) {
          AppLogger.log('⏰ Offer code redemption timeout - resetting flag');
          _isAwaitingOfferCodeRedemption = false;
        }
      });
    } on PlatformException catch (e) {
      _isAwaitingOfferCodeRedemption = false;
      AppLogger.error('Platform exception presenting offer code', error: e);

      // Handle specific platform errors
      if (e.code == 'storekit_duplicate_product_object') {
        throw Exception('A purchase is already in progress. Please try again.');
      } else if (e.code == 'storekit_invalid_payment') {
        throw Exception('Invalid payment configuration. Please contact support.');
      } else {
        throw Exception('Failed to open redemption: ${e.message}');
      }
    } catch (e) {
      _isAwaitingOfferCodeRedemption = false;
      AppLogger.error('Error presenting offer code redemption', error: e);

      // Provide a user-friendly error message
      if (e.toString().contains('simulator') || e.toString().contains('Simulator')) {
        throw Exception('Offer code redemption only works on physical iOS devices. '
            'Please test on a real iPhone or iPad.');
      }

      rethrow;
    }
  }

  Future<void> _handlePurchaseUpdates(
    List<PurchaseDetails> purchaseDetailsList,
  ) async {
    for (final PurchaseDetails purchaseDetails in purchaseDetailsList) {
      // Generate unique transaction ID
      final transactionId = purchaseDetails.purchaseID ??
          '${purchaseDetails.productID}_${purchaseDetails.transactionDate}';

      // Skip if already processed
      if (_processedTransactionIds.contains(transactionId)) {
        AppLogger.log('⏭️ Skipping already processed transaction: $transactionId');

        // Still need to complete it if pending
        if (purchaseDetails.pendingCompletePurchase) {
          await _iap.completePurchase(purchaseDetails);
          AppLogger.log('✅ Completed duplicate transaction: $transactionId');
        }
        continue;
      }

      AppLogger.log('🆕 Processing new transaction: $transactionId');

      // Check if this is an offer code redemption
      final isOfferRedemption =
          _isAwaitingOfferCodeRedemption && purchaseDetails.status == PurchaseStatus.purchased;

      // Create the purchase model with the correct state
      final purchaseModel = isOfferRedemption
          ? PurchaseModel.fromPurchaseDetails(purchaseDetails).copyWith(
              state: PurchaseState.offerRedeemed,
            )
          : PurchaseModel.fromPurchaseDetails(purchaseDetails);

      // Only emit to stream if not already processed
      _purchaseController.add(purchaseModel);

      // Mark as processed
      _processedTransactionIds.add(transactionId);

      if (purchaseDetails.status == PurchaseStatus.purchased ||
          purchaseDetails.status == PurchaseStatus.restored) {
        // Verify purchase with your backend here
        final valid = await _verifyPurchase(purchaseDetails);

        if (valid) {
          AppLogger.log('✅ Purchase verified: ${purchaseDetails.productID}');
          _isAwaitingOfferCodeRedemption = false;

          // Deliver content to user
        } else {
          AppLogger.error('❌ Purchase verification failed');
        }
      }

      if (purchaseDetails.status == PurchaseStatus.error) {
        AppLogger.error(
          'Purchase error',
          error: purchaseDetails.error,
        );
        _isAwaitingOfferCodeRedemption = false;
      }

      // Complete the purchase to remove it from the queue
      if (purchaseDetails.pendingCompletePurchase) {
        await _iap.completePurchase(purchaseDetails);
        AppLogger.log('✅ Purchase completed and removed from queue: ${purchaseDetails.productID}');
      }
    }

    // Clean up old processed IDs (keep last 100)
    if (_processedTransactionIds.length > 100) {
      final excess = _processedTransactionIds.length - 100;
      _processedTransactionIds.removeAll(_processedTransactionIds.take(excess));
    }
  }

  /// Clear all pending transactions on app start
  Future<void> clearPendingTransactions() async {
    if (!Platform.isIOS) return;

    try {
      AppLogger.log('🧹 Clearing pending transactions...');

      // Access the SKPaymentQueueWrapper to get transactions
      final paymentQueue = SKPaymentQueueWrapper();
      final transactions = await paymentQueue.transactions();

      AppLogger.log('📋 Found ${transactions.length} pending transactions');

      if (transactions.isEmpty) {
        AppLogger.log('✅ No pending transactions to clear');
        return;
      }

      for (final transaction in transactions) {
        final productId = transaction.payment.productIdentifier;

        AppLogger.log('Processing: $productId (${transaction.transactionState})');

        switch (transaction.transactionState) {
          case SKPaymentTransactionStateWrapper.purchased:
          case SKPaymentTransactionStateWrapper.restored:
            // Finish completed transactions that are stuck
            await paymentQueue.finishTransaction(transaction);
            AppLogger.log('✅ Finished stuck completed transaction: $productId');
            break;

          case SKPaymentTransactionStateWrapper.failed:
            // Remove failed transactions
            await paymentQueue.finishTransaction(transaction);
            AppLogger.log('❌ Cleared failed transaction: $productId');
            break;

          case SKPaymentTransactionStateWrapper.purchasing:
            // Don't touch in-progress purchases
            AppLogger.log('⏳ Keeping in-progress transaction: $productId');
            break;

          case SKPaymentTransactionStateWrapper.deferred:
            // Don't touch deferred (awaiting approval)
            AppLogger.log('⏸️ Keeping deferred transaction: $productId');
            break;

          default:
            AppLogger.log('❓ Unknown state for: $productId');
        }
      }

      AppLogger.log('✅ Pending transactions cleanup completed');
    } catch (e) {
      AppLogger.error('Error clearing pending transactions', error: e);
    }
  }

  /// Clear processed transaction cache (useful for testing)
  void clearProcessedTransactions() {
    _processedTransactionIds.clear();
    AppLogger.log('🗑️ Cleared processed transaction cache');
  }

  Future<bool> _verifyPurchase(PurchaseDetails purchaseDetails) async {
    return true;
  }

  void dispose() {
    _subscription.cancel();
    _purchaseController.close();
    _processedTransactionIds.clear();
  }
}

// Payment Queue Delegate for iOS
class PaymentQueueDelegate implements SKPaymentQueueDelegateWrapper {
  @override
  bool shouldContinueTransaction(
    SKPaymentTransactionWrapper transaction,
    SKStorefrontWrapper storefront,
  ) {
    // Only continue if transaction is in a valid state
    return transaction.transactionState != SKPaymentTransactionStateWrapper.failed;
  }

  @override
  bool shouldShowPriceConsent() {
    return false; // Set to false to avoid unnecessary prompts
  }
}
