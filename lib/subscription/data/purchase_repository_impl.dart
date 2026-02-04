import 'package:fpdart/fpdart.dart';
import 'package:java_go/subscription/data/product_model.dart';

import '../core/logger.dart';
import '../domain/product_entity.dart';
import '../domain/purchase_entity.dart';
import '../domain/purchase_repository.dart';
import 'iap_datasource.dart';

class PurchaseRepositoryImpl implements PurchaseRepository {
  final IAPDataSource dataSource;

  PurchaseRepositoryImpl(this.dataSource);

  @override
  Future<Either<String, List<ProductEntity>>> fetchProducts() async {
    try {
      final isAvailable = await dataSource.isAvailable();

      if (!isAvailable) {
        return const Left('Store not available');
      }

      final products = await dataSource.fetchProducts();
      return Right(products);
    } catch (e) {
      AppLogger.error('Repository: Error fetching products', error: e);
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, bool>> purchaseSubscription(String productId) async {
    try {
      final productsResult = await fetchProducts();

      return productsResult.fold(
        (error) => Left(error),
        (products) async {
          final product = products.firstWhere(
            (p) => p.id == productId,
            orElse: () => throw Exception('Product not found'),
          );

          if (product is ProductModel) {
            final success = await dataSource.purchaseSubscription(product);
            return Right(success);
          }

          return const Left('Invalid product type');
        },
      );
    } catch (e) {
      AppLogger.error('Repository: Error purchasing subscription', error: e);
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, List<PurchaseEntity>>> restorePurchases() async {
    try {
      await dataSource.restorePurchases();
      // Purchases will be delivered via the purchase stream
      return const Right([]);
    } catch (e) {
      AppLogger.error('Repository: Error restoring purchases', error: e);
      return Left(e.toString());
    }
  }

  @override
  Future<void> presentOfferCodeRedemption() async {
    try {
      await dataSource.presentOfferCodeRedemption();
    } catch (e) {
      AppLogger.error('Repository: Error presenting offer code redemption', error: e);
      rethrow;
    }
  }

  // Future<void> presentOfferCodeRedemption() async {
  //   try {
  //     await dataSource.openRedeemSheet();
  //   } catch (e) {
  //     AppLogger.error('Repository: Error presenting offer code redemption', error: e);
  //     rethrow;
  //   }
  // }

  @override
  Stream<PurchaseEntity> get purchaseStream => dataSource.purchaseStream;

  @override
  Future<void> dispose() async {
    dataSource.dispose();
  }
}
