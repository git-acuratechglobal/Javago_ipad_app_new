import 'package:fpdart/fpdart.dart';
import 'package:java_go/subscription/domain/product_entity.dart';
import 'package:java_go/subscription/domain/purchase_entity.dart';

abstract class PurchaseRepository {
  Future<Either<String, List<ProductEntity>>> fetchProducts();
  Future<Either<String, bool>> purchaseSubscription(String productId);
  Future<Either<String, List<PurchaseEntity>>> restorePurchases();
  Stream<PurchaseEntity> get purchaseStream;
  Future<void> presentOfferCodeRedemption();
  Future<void> dispose();
}
