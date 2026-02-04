import 'package:equatable/equatable.dart';

enum PurchaseState { pending, purchased, restored, failed, canceled, offerRedeemed }

class PurchaseEntity extends Equatable {
  final String productId;
  final String? transactionId;
  final PurchaseState state;
  final String? purchaseID;
  final DateTime? purchaseDate;
  final String? error;
  final String? expirationDate;

  const PurchaseEntity({
    required this.productId,
    this.transactionId,
    required this.state,
    this.purchaseID,
    this.purchaseDate,
    this.error,
    this.expirationDate,
  });

  PurchaseEntity copyWith({
    String? productId,
    String? transactionId,
    PurchaseState? state,
    String? purchaseID,
    DateTime? purchaseDate,
    String? error,
    String? expirationDate,
  }) {
    return PurchaseEntity(
      productId: productId ?? this.productId,
      transactionId: transactionId ?? this.transactionId,
      state: state ?? this.state,
      purchaseID: purchaseID ?? this.purchaseID,
      purchaseDate: purchaseDate ?? this.purchaseDate,
      error: error ?? this.error,
      expirationDate: expirationDate ?? this.expirationDate,
    );
  }

  @override
  List<Object?> get props => [productId, transactionId, state, purchaseDate, error];
}
