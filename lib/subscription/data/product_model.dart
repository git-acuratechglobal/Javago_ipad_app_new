import 'package:in_app_purchase/in_app_purchase.dart';

import '../domain/product_entity.dart';

class ProductModel extends ProductEntity {
  final ProductDetails productDetails;

  const ProductModel({
    required this.productDetails,
    required super.id,
    required super.title,
    required super.description,
    required super.price,
    required super.currencyCode,
    required super.rawPrice,
  });

  factory ProductModel.fromProductDetails(ProductDetails details) {
    return ProductModel(
      productDetails: details,
      id: details.id,
      title: details.title,
      description: details.description,
      price: details.price,
      currencyCode: details.currencyCode,
      rawPrice: details.rawPrice,
    );
  }
}
