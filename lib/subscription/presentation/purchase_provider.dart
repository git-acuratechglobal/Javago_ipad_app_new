import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/purchase_constant.dart';
import '../data/iap_datasource.dart';
import '../data/purchase_repository_impl.dart';
import '../domain/featch_products_usecase.dart';
import '../domain/product_entity.dart';
import '../domain/purchase_entity.dart';
import '../domain/purchase_repository.dart';
import '../domain/purchase_subscription_usecase.dart';
import '../domain/restore_purchase_usecase.dart';

// Providers
final iapDataSourceProvider = Provider<IAPDataSource>((ref) {
  final dataSource = IAPDataSource();
  dataSource.initialize();

  ref.onDispose(() {
    dataSource.dispose();
  });

  return dataSource;
});

final purchaseRepositoryProvider = Provider<PurchaseRepository>((ref) {
  final dataSource = ref.watch(iapDataSourceProvider);
  return PurchaseRepositoryImpl(dataSource);
});

final fetchProductsUseCaseProvider = Provider<FetchProductsUseCase>((ref) {
  final repository = ref.watch(purchaseRepositoryProvider);
  return FetchProductsUseCase(repository);
});

final purchaseSubscriptionUseCaseProvider = Provider<PurchaseSubscriptionUseCase>((ref) {
  final repository = ref.watch(purchaseRepositoryProvider);
  return PurchaseSubscriptionUseCase(repository);
});

final restorePurchasesUseCaseProvider = Provider<RestorePurchasesUseCase>((ref) {
  final repository = ref.watch(purchaseRepositoryProvider);
  return RestorePurchasesUseCase(repository);
});

// Purchase Status Model
// class PurchaseStatus {
//   final PurchaseState state;
//   final String? message;
//   final String? productId;
//   final String? purchaseID;
//   final String? expirationDate;
//   const PurchaseStatus({
//     required this.state,
//     this.message,
//     this.productId,
//     this.purchaseID,
//     this.expirationDate,
//   });

//   PurchaseStatus copyWith({
//     PurchaseState? state,
//     String? message,
//     String? productId,
//     String? purchaseID,
//     String? expirationDate,
//   }) {
//     return PurchaseStatus(
//       state: state ?? this.state,
//       message: message ?? this.message,
//       productId: productId ?? this.productId,
//       purchaseID: purchaseID ?? this.purchaseID,
//       expirationDate: expirationDate ?? this.expirationDate,
//     );
//   }

//   static PurchaseStatus idle() => PurchaseStatus(
//         state: PurchaseState.pending, // Using pending as idle
//       );

//   bool get shouldShowNotification =>
//       state == PurchaseState.purchased ||
//       state == PurchaseState.restored ||
//       state == PurchaseState.failed ||
//       state == PurchaseState.offerRedeemed ||
//       state == PurchaseState.canceled;

//   bool get shouldNavigateBack =>
//       state == PurchaseState.purchased || state == PurchaseState.restored;
// }

class PurchaseStatus {
  final PurchaseState state;
  final String? message;
  final String? productId;
  final String? purchaseID;
  final String? expirationDate;

  const PurchaseStatus({
    required this.state,
    this.message,
    this.productId,
    this.purchaseID,
    this.expirationDate,
  });

  PurchaseStatus copyWith({
    PurchaseState? state,
    String? message,
    String? productId,
    String? purchaseID,
    String? expirationDate,
  }) {
    return PurchaseStatus(
      state: state ?? this.state,
      message: message ?? this.message,
      productId: productId ?? this.productId,
      purchaseID: purchaseID ?? this.purchaseID,
      expirationDate: expirationDate ?? this.expirationDate,
    );
  }

  static PurchaseStatus idle() => PurchaseStatus(
        state: PurchaseState.pending,
      );

  bool get shouldShowNotification =>
      state == PurchaseState.purchased ||
      state == PurchaseState.restored ||
      state == PurchaseState.failed ||
      state == PurchaseState.offerRedeemed ||
      state == PurchaseState.canceled;

  bool get shouldNavigateBack =>
      state == PurchaseState.purchased ||
      state == PurchaseState.restored ||
      state == PurchaseState.offerRedeemed;
}

// Combined State Model
class PurchaseNotifierState {
  final AsyncValue<List<ProductEntity>> products;
  final PurchaseStatus? purchaseStatus;

  const PurchaseNotifierState({
    required this.products,
    this.purchaseStatus,
  });

  PurchaseNotifierState copyWith({
    AsyncValue<List<ProductEntity>>? products,
    PurchaseStatus? purchaseStatus,
  }) {
    return PurchaseNotifierState(
      products: products ?? this.products,
      purchaseStatus: purchaseStatus ?? this.purchaseStatus,
    );
  }
}

// State Notifier
class PurchaseNotifier extends StateNotifier<PurchaseNotifierState> {
  final FetchProductsUseCase fetchProductsUseCase;
  final PurchaseSubscriptionUseCase purchaseSubscriptionUseCase;
  final RestorePurchasesUseCase restorePurchasesUseCase;
  final PurchaseRepository repository;

  StreamSubscription<PurchaseEntity>? _purchaseSubscription;

  PurchaseNotifier({
    required this.fetchProductsUseCase,
    required this.purchaseSubscriptionUseCase,
    required this.restorePurchasesUseCase,
    required this.repository,
  }) : super(const PurchaseNotifierState(
          products: AsyncValue.loading(),
        )) {
    _initializePurchaseStream();
    fetchProducts();
  }

  void _initializePurchaseStream() {
    _purchaseSubscription = repository.purchaseStream.listen(
      _handlePurchaseUpdate,
      onError: (error) {
        state = state.copyWith(
          products: AsyncValue.error(error, StackTrace.current),
          purchaseStatus: PurchaseStatus(
            state: PurchaseState.failed,
            message: error.toString(),
          ),
        );
      },
    );
  }

  void _handlePurchaseUpdate(PurchaseEntity purchase) {
    final String? message;

    switch (purchase.state) {
      case PurchaseState.purchased:
        message = 'Subscription purchased successfully!';

        fetchProducts();
        break;

      case PurchaseState.restored:
        message = 'Purchases restored successfully!';

        fetchProducts();
        break;

      case PurchaseState.failed:
        message = purchase.error ?? 'Purchase failed. Please try again.';
        break;

      case PurchaseState.canceled:
        message = 'Purchase canceled by user';
        break;
      case PurchaseState.offerRedeemed:
        message = 'Offer code redeemed successfully!';
        break;
      case PurchaseState.pending:
        message = 'Processing purchase...';
        break;
    }

    state = state.copyWith(
      purchaseStatus: PurchaseStatus(
        state: purchase.state,
        message: message,
        productId: purchase.productId,
        purchaseID: purchase.purchaseID,
        expirationDate: purchase.expirationDate,
      ),
    );
  }

  Future<void> fetchProducts() async {
    state = state.copyWith(
      products: const AsyncValue.loading(),
    );

    final result = await fetchProductsUseCase();

    result.fold(
      (error) => state = state.copyWith(
        products: AsyncValue.error(error, StackTrace.current),
      ),
      (products) => state = state.copyWith(
        products: AsyncValue.data(products),
      ),
    );
  }

  Future<void> purchaseSubscription(String productId) async {
    // Set pending status
    state = state.copyWith(
      purchaseStatus: PurchaseStatus(
        state: PurchaseState.pending,
        message: 'Initiating purchase...',
        productId: productId,
        purchaseID: null,
      ),
    );

    final result = await purchaseSubscriptionUseCase(productId);

    result.fold(
      (error) {
        state = state.copyWith(
          purchaseStatus: PurchaseStatus(
            state: PurchaseState.failed,
            message: error.toString(),
            productId: productId,
          ),
        );
      },
      (success) {
        if (!success) {
          state = state.copyWith(
            purchaseStatus: PurchaseStatus(
              state: PurchaseState.failed,
              message: PurchaseConstants.purchaseError,
              productId: productId,
            ),
          );
        }
        // Success will be handled by purchase stream
      },
    );
  }

  Future<void> restorePurchases() async {
    // Set pending status for restore
    state = state.copyWith(
      purchaseStatus: PurchaseStatus(
        state: PurchaseState.pending,
        message: 'Restoring purchases...',
      ),
    );

    final result = await restorePurchasesUseCase();

    result.fold(
      (error) {
        state = state.copyWith(
          purchaseStatus: PurchaseStatus(
            state: PurchaseState.failed,
            message: error.toString(),
          ),
        );
      },
      (_) {
        fetchProducts();
      },
    );
  }

  Future<void> presentOfferCodeRedemption() async {
    try {
      state = state.copyWith(
        purchaseStatus: PurchaseStatus(
          state: PurchaseState.pending,
          message: 'Opening offer code redemption...',
        ),
      );

      await repository.presentOfferCodeRedemption();

      state = state.copyWith(purchaseStatus: null);
    } catch (error) {
      state = state.copyWith(
        purchaseStatus: PurchaseStatus(
          state: PurchaseState.failed,
          message: 'Failed to open offer code redemption: $error',
        ),
      );
    }
  }

  // Future<void> presentOfferCodeRedemption() async {
  //   try {
  //     state = state.copyWith(
  //       purchaseStatus: PurchaseStatus(
  //         state: PurchaseState.pending,
  //         message: 'Opening offer code redemption...',
  //       ),
  //     );

  //     await repository.presentOfferCodeRedemption();

  //     state = state.copyWith(purchaseStatus: null);
  //   } catch (error) {
  //     state = state.copyWith(
  //       purchaseStatus: PurchaseStatus(
  //         state: PurchaseState.failed,
  //         message: 'Failed to open offer code redemption: $error',
  //       ),
  //     );
  //   }
  // }

  void resetPurchaseStatus() {
    state = state.copyWith(
      purchaseStatus: null,
    );
  }

  @override
  void dispose() {
    _purchaseSubscription?.cancel();
    super.dispose();
  }
}

final purchaseNotifierProvider = StateNotifierProvider<PurchaseNotifier, PurchaseNotifierState>(
  (ref) {
    final fetchProductsUseCase = ref.watch(fetchProductsUseCaseProvider);
    final purchaseSubscriptionUseCase = ref.watch(purchaseSubscriptionUseCaseProvider);
    final restorePurchasesUseCase = ref.watch(restorePurchasesUseCaseProvider);
    final repository = ref.watch(purchaseRepositoryProvider);

    return PurchaseNotifier(
      fetchProductsUseCase: fetchProductsUseCase,
      purchaseSubscriptionUseCase: purchaseSubscriptionUseCase,
      restorePurchasesUseCase: restorePurchasesUseCase,
      repository: repository,
    );
  },
);

// Convenience providers for easier access
final productsProvider = StateProvider<AsyncValue<List<ProductEntity>>>((ref) {
  return ref.watch(purchaseNotifierProvider).products;
});

final purchaseStatusProvider = Provider<PurchaseStatus?>((ref) {
  return ref.watch(purchaseNotifierProvider).purchaseStatus;
});
