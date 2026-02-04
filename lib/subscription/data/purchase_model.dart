// import 'package:in_app_purchase/in_app_purchase.dart';
// import 'package:in_app_purchase_storekit/in_app_purchase_storekit.dart';

// import '../domain/purchase_entity.dart';

// class PurchaseModel extends PurchaseEntity {
//   final PurchaseDetails purchaseDetails;

//   const PurchaseModel({
//     required this.purchaseDetails,
//     required super.productId,
//     super.transactionId,
//     required super.state,
//     super.purchaseDate,
//     super.error,
//   });

//   factory PurchaseModel.fromPurchaseDetails(PurchaseDetails details) {
//     PurchaseState state;
//     bool isOfferRedemption = false;

//     if (details is AppStorePurchaseDetails) {
//       final skPaymentTransaction = details.skPaymentTransaction;
//       // Check if this transaction has an offer identifier or was initiated via offer code
//       if (skPaymentTransaction.payment.applicationUsername == null &&
//           skPaymentTransaction.payment.productIdentifier.isNotEmpty) {
//         // This is a heuristic - offer code redemptions typically don't have applicationUsername
//         isOfferRedemption = true;
//       }
//     }
//     switch (details.status) {
//       case PurchaseStatus.pending:
//         state = PurchaseState.pending;
//         break;
//       case PurchaseStatus.purchased:
//         // state = PurchaseState.purchased;
//         state = isOfferRedemption ? PurchaseState.offerRedeemed : PurchaseState.purchased;
//         break;
//       case PurchaseStatus.restored:
//         state = PurchaseState.restored;
//         break;
//       case PurchaseStatus.error:
//         state = PurchaseState.failed;
//         break;
//       case PurchaseStatus.canceled:
//         state = PurchaseState.canceled;
//         break;
//     }

//     return PurchaseModel(
//       purchaseDetails: details,
//       productId: details.productID,
//       transactionId: details.purchaseID,
//       state: state,
//       purchaseDate:
//           details.transactionDate != null ? DateTime.tryParse(details.transactionDate!) : null,
//       error: details.error?.message,
//     );
//   }
// }
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_storekit/in_app_purchase_storekit.dart';

import '../domain/purchase_entity.dart';

class PurchaseModel extends PurchaseEntity {
  final PurchaseDetails purchaseDetails;

  const PurchaseModel({
    required this.purchaseDetails,
    required super.productId,
    super.transactionId,
    super.purchaseID,
    required super.state,
    super.purchaseDate,
    super.error,
    super.expirationDate,
  });

  factory PurchaseModel.fromPurchaseDetails(PurchaseDetails details) {
    PurchaseState state;
    bool isOfferRedemption = false;
    String? expirationDate;

    if (details is AppStorePurchaseDetails) {
      final skPaymentTransaction = details.skPaymentTransaction;

      // Check if this transaction has an offer identifier or was initiated via offer code
      if (skPaymentTransaction.payment.applicationUsername == null &&
          skPaymentTransaction.payment.productIdentifier.isNotEmpty) {
        // This is a heuristic - offer code redemptions typically don't have applicationUsername
        isOfferRedemption = true;
      }

      // Calculate expiration date based on product type and transaction timestamp
      if (skPaymentTransaction.transactionTimeStamp != null) {
        try {
          // transactionTimeStamp is in seconds since epoch
          final transactionDate = DateTime.fromMillisecondsSinceEpoch(
              (skPaymentTransaction.transactionTimeStamp! * 1000).toInt());

          // Determine subscription period from product ID
          final productId = details.productID.toLowerCase();
          final Duration subscriptionPeriod;

          if (productId.contains('monthly') || productId.contains('month')) {
            subscriptionPeriod = Duration(days: 30);
          } else if (productId.contains('annual') ||
              productId.contains('yearly') ||
              productId.contains('year')) {
            subscriptionPeriod = Duration(days: 365);
          } else {
            // Default to monthly if unable to determine
            subscriptionPeriod = Duration(days: 30);
          }

          final expirationDateTime = transactionDate.add(subscriptionPeriod);
          expirationDate = expirationDateTime.toIso8601String();
        } catch (e) {
          // If parsing fails, leave expirationDate as null
          print('Error parsing transaction timestamp: $e');
        }
      }
    }

    switch (details.status) {
      case PurchaseStatus.pending:
        state = PurchaseState.pending;
        break;
      case PurchaseStatus.purchased:
        state = isOfferRedemption ? PurchaseState.offerRedeemed : PurchaseState.purchased;
        break;
      case PurchaseStatus.restored:
        state = PurchaseState.restored;
        break;
      case PurchaseStatus.error:
        state = PurchaseState.failed;
        break;
      case PurchaseStatus.canceled:
        state = PurchaseState.canceled;
        break;
    }

    return PurchaseModel(
      purchaseDetails: details,
      productId: details.productID,
      transactionId: details.purchaseID,
      purchaseID: details.purchaseID,
      state: state,
      purchaseDate:
          details.transactionDate != null ? DateTime.tryParse(details.transactionDate!) : null,
      error: details.error?.message,
      expirationDate: expirationDate,
    );
  }

  PurchaseModel copyWith({
    PurchaseDetails? purchaseDetails,
    String? productId,
    String? transactionId,
    String? purchaseID,
    PurchaseState? state,
    DateTime? purchaseDate,
    String? error,
    String? expirationDate,
  }) {
    return PurchaseModel(
      purchaseDetails: purchaseDetails ?? this.purchaseDetails,
      productId: productId ?? this.productId,
      transactionId: transactionId ?? this.transactionId,
      purchaseID: purchaseID ?? this.purchaseID,
      state: state ?? this.state,
      purchaseDate: purchaseDate ?? this.purchaseDate,
      error: error ?? this.error,
      expirationDate: expirationDate ?? this.expirationDate,
    );
  }
}
