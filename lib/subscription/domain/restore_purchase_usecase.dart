

import 'package:fpdart/fpdart.dart';
import 'package:java_go/subscription/domain/purchase_entity.dart';
import 'package:java_go/subscription/domain/purchase_repository.dart';

class RestorePurchasesUseCase {
  final PurchaseRepository repository;

  RestorePurchasesUseCase(this.repository);

  Future<Either<String, List<PurchaseEntity>>> call() {
    return repository.restorePurchases();
  }
}
