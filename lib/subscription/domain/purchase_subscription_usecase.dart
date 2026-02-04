import 'package:fpdart/fpdart.dart';
import 'package:java_go/subscription/domain/purchase_repository.dart';



class PurchaseSubscriptionUseCase {
  final PurchaseRepository repository;

  PurchaseSubscriptionUseCase(this.repository);

  Future<Either<String, bool>> call(String productId) {
    return repository.purchaseSubscription(productId);
  }
}
