// import 'package:json_annotation/json_annotation.dart';
// part 'order_detail.g.dart';

// @JsonSerializable()
// class GetOrderDetails {
//   @JsonKey(name: "status")
//   String? status;
//   @JsonKey(name: "message")
//   String? message;
//   @JsonKey(name: "orders")
//   List<Order>? orders;

//   GetOrderDetails({
//     this.status,
//     this.message,
//     this.orders,
//   });

//   factory GetOrderDetails.fromJson(Map<String, dynamic> json) =>
//       _$GetOrderDetailsFromJson(json);

//   Map<String, dynamic> toJson() => _$GetOrderDetailsToJson(this);

//   Map<String, List<Order>> groupOrdersByCustomer() {
//     final Map<String, List<Order>> customerOrders = {};
//     if (orders != null && orders!.isNotEmpty) {
//       for (var item in orders!) {
//         final customerName = item.customerName ?? "";

//         if (!customerOrders.containsKey(customerName)) {
//           customerOrders[customerName] = [];
//         }

//         customerOrders[customerName]!.add(item);
//       }
//     }

//     return customerOrders;
//   }
// }

// @JsonSerializable()
// class Order {
//   @JsonKey(name: "item_id")
//   int? itemId;
//   @JsonKey(name: "cafe_menu_id")
//   dynamic cafeMenuId;
//   @JsonKey(name: "item_name")
//   String? itemName;
//   @JsonKey(name: "item_size")
//   String? itemSize;
//   @JsonKey(name: "item_type")
//   String? itemType;
//   @JsonKey(name: "item_image")
//   String? itemImage;
//   @JsonKey(name: "addon_sizes")
//   List<AddonSize>? addonSizes;
//   @JsonKey(name: "item_amount")
//   int? itemAmount;
//   @JsonKey(name: "item_category")
//   String? itemCategory;
//   @JsonKey(name: "item_quantity")
//   int? itemQuantity;
//   @JsonKey(name: "item_description")
//   String? itemDescription;
//   @JsonKey(name: "is_suggested_item")
//   int? isSuggestedItem;
//   @JsonKey(name: "customer_name")
//   String? customerName;
//   @JsonKey(name: "creator_name")
//   String? creatorName;
//   @JsonKey(name: "request_unique_id")
//   String? requestUniqueId;
//   @JsonKey(name: "order_number")
//   String? orderNumber;

//   Order({
//     this.itemId,
//     this.cafeMenuId,
//     this.itemName,
//     this.itemSize,
//     this.itemType,
//     this.itemImage,
//     this.addonSizes,
//     this.itemAmount,
//     this.itemCategory,
//     this.itemQuantity,
//     this.itemDescription,
//     this.isSuggestedItem,
//     this.customerName,
//     this.creatorName,
//     this.requestUniqueId,
//     this.orderNumber,
//   });

//   factory Order.fromJson(Map<String, dynamic> json) => _$OrderFromJson(json);

//   Map<String, dynamic> toJson() => _$OrderToJson(this);
// }

// @JsonSerializable()
// class AddonSize {
//   @JsonKey(name: "addon_name")
//   String? addonName;
//   @JsonKey(name: "addon_size_name")
//   String? addonSizeName;
//   @JsonKey(name: "addon_size_price")
//   String? addonSizePrice;

//   AddonSize({
//     this.addonName,
//     this.addonSizeName,
//     this.addonSizePrice,
//   });

//   factory AddonSize.fromJson(Map<String, dynamic> json) =>
//       _$AddonSizeFromJson(json);

//   Map<String, dynamic> toJson() => _$AddonSizeToJson(this);
// }

// import 'package:json_annotation/json_annotation.dart';
// part 'order_detail.g.dart';

// @JsonSerializable()
// class GetOrderDetails {
//   @JsonKey(name: "status")
//   String? status;
//   @JsonKey(name: "message")
//   String? message;
//   @JsonKey(name: "orders")
//   List<Order>? orders;
//   @JsonKey(name: "total_orders")
//   List<OrderTotal>? totalOrders;

//   // NEW: Individual order summary fields
//   @JsonKey(name: "discounted_amount")
//   int? discountedAmount;
//   @JsonKey(name: "tota_amount")
//   String? totalAmount;

//   GetOrderDetails({
//     this.status,
//     this.message,
//     this.orders,
//     this.totalOrders,
//     this.discountedAmount,
//     this.totalAmount,
//   });

//   factory GetOrderDetails.fromJson(Map<String, dynamic> json) => _$GetOrderDetailsFromJson(json);

//   Map<String, dynamic> toJson() => _$GetOrderDetailsToJson(this);

//   // Your existing grouping method
//   Map<String, List<Order>> groupOrdersByCustomer() {
//     final Map<String, List<Order>> customerOrders = {};
//     if (orders != null && orders!.isNotEmpty) {
//       for (var item in orders!) {
//         final customerName = item.customerName ?? "";
//         if (!customerOrders.containsKey(customerName)) {
//           customerOrders[customerName] = [];
//         }
//         customerOrders[customerName]!.add(item);
//       }
//     }
//     return customerOrders;
//   }

//   // Helper to get total amount (handles both response types)
//   String? get displayTotalAmount {
//     return totalAmount ?? totalOrders?.firstOrNull?.totalAmount;
//   }
// }

// @JsonSerializable()
// class Order {
//   @JsonKey(name: "item_id")
//   int? itemId;
//   @JsonKey(name: "cafe_menu_id")
//   dynamic cafeMenuId;
//   @JsonKey(name: "item_name")
//   String? itemName;
//   @JsonKey(name: "item_size")
//   String? itemSize;
//   @JsonKey(name: "item_type")
//   String? itemType;
//   @JsonKey(name: "item_image")
//   String? itemImage;
//   @JsonKey(name: "addon_sizes")
//   List<AddonSize>? addonSizes;
//   @JsonKey(name: "item_amount")
//   int? itemAmount;
//   @JsonKey(name: "item_category")
//   String? itemCategory;
//   @JsonKey(name: "item_quantity")
//   int? itemQuantity;
//   @JsonKey(name: "item_description")
//   String? itemDescription;
//   @JsonKey(name: "is_suggested_item")
//   int? isSuggestedItem;

//   // Additional group order fields
//   @JsonKey(name: "fulfillment_uid")
//   String? fulfillmentUid;
//   @JsonKey(name: "prepared")
//   String? prepared;
//   @JsonKey(name: "status_tag")
//   String? statusTag;
//   @JsonKey(name: "customer_id")
//   int? customerId;
//   @JsonKey(name: "customer_name")
//   String? customerName;
//   @JsonKey(name: "creator_name")
//   String? creatorName;
//   @JsonKey(name: "request_unique_id")
//   String? requestUniqueId;
//   @JsonKey(name: "order_number")
//   String? orderNumber;

//   Order({
//     this.itemId,
//     this.cafeMenuId,
//     this.itemName,
//     this.itemSize,
//     this.itemType,
//     this.itemImage,
//     this.addonSizes,
//     this.itemAmount,
//     this.itemCategory,
//     this.itemQuantity,
//     this.itemDescription,
//     this.isSuggestedItem,
//     this.fulfillmentUid,
//     this.prepared,
//     this.statusTag,
//     this.customerId,
//     this.customerName,
//     this.creatorName,
//     this.requestUniqueId,
//     this.orderNumber,
//   });

//   factory Order.fromJson(Map<String, dynamic> json) => _$OrderFromJson(json);
//   Map<String, dynamic> toJson() => _$OrderToJson(this);
// }

// @JsonSerializable()
// class AddonSize {
//   @JsonKey(name: "name")
//   String? name;
//   @JsonKey(name: "price")
//   int? price;

//   AddonSize({
//     this.name,
//     this.price,
//   });

//   factory AddonSize.fromJson(Map<String, dynamic> json) => _$AddonSizeFromJson(json);
//   Map<String, dynamic> toJson() => _$AddonSizeToJson(this);
// }

// @JsonSerializable()
// class OrderTotal {
//   @JsonKey(name: "id")
//   int? id;
//   @JsonKey(name: "order_number")
//   String? orderNumber;
//   @JsonKey(name: "user_id")
//   int? userId;
//   @JsonKey(name: "cafe_id")
//   int? cafeId;
//   @JsonKey(name: "group_id")
//   int? groupId;
//   @JsonKey(name: "group_coffee_run_id")
//   String? groupCoffeeRunId;
//   @JsonKey(name: "is_main_order")
//   int? isMainOrder;
//   @JsonKey(name: "total_amount")
//   String? totalAmount;
//   @JsonKey(name: "request_unique_id")
//   String? requestUniqueId;
//   @JsonKey(name: "status")
//   int? status;
//   @JsonKey(name: "creator_name")
//   String? creatorName;
//   @JsonKey(name: "user")
//   dynamic user;

//   OrderTotal({
//     this.id,
//     this.orderNumber,
//     this.userId,
//     this.cafeId,
//     this.groupId,
//     this.groupCoffeeRunId,
//     this.isMainOrder,
//     this.totalAmount,
//     this.requestUniqueId,
//     this.status,
//     this.creatorName,
//     this.user,
//   });

//   factory OrderTotal.fromJson(Map<String, dynamic> json) => _$OrderTotalFromJson(json);
//   Map<String, dynamic> toJson() => _$OrderTotalToJson(this);
// }
import 'package:json_annotation/json_annotation.dart';
part 'order_detail.g.dart';

@JsonSerializable()
class GetOrderDetails {
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "message")
  String? message;
  @JsonKey(name: "orders")
  List<Order>? orders;
  @JsonKey(name: "total_orders")
  dynamic totalOrders;

  @JsonKey(name: "discounted_amount")
  int? discountedAmount;
  @JsonKey(name: "total_amount")
  String? totalAmount;

  GetOrderDetails({
    this.status,
    this.message,
    this.orders,
    this.totalOrders,
    this.discountedAmount,
    this.totalAmount,
  });

  factory GetOrderDetails.fromJson(Map<String, dynamic> json) => _$GetOrderDetailsFromJson(json);
  Map<String, dynamic> toJson() => _$GetOrderDetailsToJson(this);

  bool get isGroupCoffeeRun {
    if (totalOrders == null) return false;
    if (totalOrders is List) {
      final list = totalOrders as List;
      if (list.isNotEmpty) {
        final first = list.first;
        return first is Map<String, dynamic> &&
            (first['group_coffee_run_id'] != null ||
                first['group_id'] != null ||
                first['is_main_order'] != null ||
                first['service_charge'] != null);
      }
    }
    return false;
  }

  bool get isIndividualOrder => !isGroupCoffeeRun;

  Map<String, List<Order>> groupOrdersByCustomer() {
    final Map<String, List<Order>> customerOrders = {};
    if (orders != null && orders!.isNotEmpty) {
      for (var item in orders!) {
        final customerName = item.customerName ?? "Unknown";
        customerOrders.putIfAbsent(customerName, () => []).add(item);
      }
    }
    return customerOrders;
  }

  String? get individualTotalAmount => totalAmount;

  Map<String, OrderSummary> get groupTotalAmountsByCustomer {
    final Map<String, OrderSummary> summaries = {};
    if (isGroupCoffeeRun && totalOrders is List) {
      final totalList = totalOrders as List;
      for (var totalOrder in totalList) {
        if (totalOrder is Map<String, dynamic>) {
          final userName = totalOrder['user']?['name'] ?? totalOrder['creator_name'] ?? "Unknown";
          final totalAmount = double.tryParse(totalOrder['total_amount'] ?? '0') ?? 0.0;
          final serviceCharge = (totalOrder['service_charge'] ?? 0).toDouble();
          final itemTotal = calculateItemTotalForCustomer(userName);

          summaries[userName] = OrderSummary(
            totalAmount: totalAmount,
            serviceCharge: serviceCharge,
            itemTotal: itemTotal,
            discount: itemTotal > totalAmount ? (itemTotal - totalAmount) : 0.0,
          );
        }
      }
    }
    return summaries;
  }

  double? calculateDiscountForCustomer(String customerId) {
    if (!isGroupCoffeeRun || orders == null) return null;

    final customerOrders =
        orders!.where((order) => order.customerId?.toString() == customerId).toList();

    if (customerOrders.isEmpty) return null;

    final itemTotal = customerOrders.fold<double>(0, (sum, item) => sum + (item.itemAmount ?? 0));

    if (totalOrders is List) {
      final totalList = totalOrders as List;
      final matchingTotalOrder = totalList.firstWhereOrNull((total) {
        if (total is Map<String, dynamic>) {
          return total['user_id']?.toString() == customerId;
        }
        return false;
      });

      if (matchingTotalOrder != null) {
        final totalAmount = double.tryParse(matchingTotalOrder['total_amount'] ?? '0') ?? 0;
        final discount = itemTotal - totalAmount;
        return discount > 0 ? discount : null;
      }
    }
    return null;
  }

  double calculateItemTotalForCustomer(String customerName) {
    final customerOrders =
        orders?.where((order) => (order.customerName ?? "") == customerName).toList() ?? [];
    return customerOrders.fold<double>(0, (sum, item) => sum + (item.itemAmount ?? 0));
  }

  Order? get firstOrder => orders?.isNotEmpty == true ? orders!.first : null;
}

@JsonSerializable()
class Order {
  @JsonKey(name: "item_id")
  int? itemId;
  @JsonKey(name: "cafe_menu_id")
  dynamic cafeMenuId;
  @JsonKey(name: "item_name")
  String? itemName;
  @JsonKey(name: "item_size")
  String? itemSize;
  @JsonKey(name: "item_type")
  String? itemType;
  @JsonKey(name: "item_image")
  String? itemImage;
  @JsonKey(name: "addon_sizes")
  List<AddonSize>? addonSizes;
  @JsonKey(name: "item_amount")
  int? itemAmount;
  @JsonKey(name: "item_category")
  String? itemCategory;
  @JsonKey(name: "item_quantity")
  int? itemQuantity;
  @JsonKey(name: "item_description")
  String? itemDescription;
  @JsonKey(name: "is_suggested_item")
  int? isSuggestedItem;

  @JsonKey(name: "fulfillment_uid")
  String? fulfillmentUid;
  @JsonKey(name: "prepared")
  String? prepared;
  @JsonKey(name: "status_tag")
  String? statusTag;
  @JsonKey(name: "customer_id")
  int? customerId;
  @JsonKey(name: "customer_name")
  String? customerName;
  @JsonKey(name: "creator_name")
  String? creatorName;
  @JsonKey(name: "request_unique_id")
  String? requestUniqueId;
  @JsonKey(name: "order_number")
  String? orderNumber;

  Order({
    this.itemId,
    this.cafeMenuId,
    this.itemName,
    this.itemSize,
    this.itemType,
    this.itemImage,
    this.addonSizes,
    this.itemAmount,
    this.itemCategory,
    this.itemQuantity,
    this.itemDescription,
    this.isSuggestedItem,
    this.fulfillmentUid,
    this.prepared,
    this.statusTag,
    this.customerId,
    this.customerName,
    this.creatorName,
    this.requestUniqueId,
    this.orderNumber,
  });

  factory Order.fromJson(Map<String, dynamic> json) => _$OrderFromJson(json);
  Map<String, dynamic> toJson() => _$OrderToJson(this);
}

@JsonSerializable()
class AddonSize {
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "price")
  int? price;

  AddonSize({
    this.name,
    this.price,
  });

  factory AddonSize.fromJson(Map<String, dynamic> json) => _$AddonSizeFromJson(json);
  Map<String, dynamic> toJson() => _$AddonSizeToJson(this);
}

@JsonSerializable()
class OrderSummary {
  final double totalAmount;
  final double serviceCharge;
  final double itemTotal;
  final double discount;

  OrderSummary({
    required this.totalAmount,
    required this.serviceCharge,
    required this.itemTotal,
    required this.discount,
  });

  String get finalAmount => totalAmount.toStringAsFixed(2);
  String get displayServiceCharge => serviceCharge.toStringAsFixed(2);
}

extension ListExtension<T> on List<T> {
  T? firstWhereOrNull(bool Function(T) test) {
    try {
      return firstWhere(test);
    } catch (e) {
      return null;
    }
  }
}
