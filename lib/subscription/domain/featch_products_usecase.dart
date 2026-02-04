

import 'package:fpdart/fpdart.dart';
import 'package:java_go/subscription/domain/product_entity.dart';
import 'package:java_go/subscription/domain/purchase_repository.dart';

class FetchProductsUseCase {
  final PurchaseRepository repository;

  FetchProductsUseCase(this.repository);

  Future<Either<String, List<ProductEntity>>> call() {
    return repository.fetchProducts();
  }
}
