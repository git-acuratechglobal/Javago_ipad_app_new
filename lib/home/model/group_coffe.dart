// import 'package:json_annotation/json_annotation.dart';
// import 'dart:convert';
// part 'group_coffe.g.dart';

// GroupCoffeRun groupCoffeRunFromJson(String? str) => GroupCoffeRun.fromJson(json.decode(str ?? ""));

// String? groupCoffeRunToJson(GroupCoffeRun data) => json.encode(data.toJson());

// @JsonSerializable()
// class GroupCoffeRun {
//   @JsonKey(name: "status")
//   String? status;
//   @JsonKey(name: "message")
//   String? message;
//   @JsonKey(name: "orders")
//   List<Order>? orders;
//   @JsonKey(name: "total_orders")
//   List<TotalOrder>? totalOrders;

//   GroupCoffeRun({
//     this.status,
//     this.message,
//     this.orders,
//     this.totalOrders,
//   });

//   factory GroupCoffeRun.fromJson(Map<String, dynamic> json) => _$GroupCoffeRunFromJson(json);

//   Map<String, dynamic> toJson() => _$GroupCoffeRunToJson(this);
// }

// @JsonSerializable()
// class Order {
//   @JsonKey(name: "item_name")
//   String? itemName;
//   @JsonKey(name: "item_amount")
//   int? itemAmount;
//   @JsonKey(name: "item_quantity")
//   int? itemQuantity;
//   @JsonKey(name: "fulfillment_uid")
//   String? fulfillmentUid;
//   @JsonKey(name: "state")
//   String? state;
//   @JsonKey(name: "status_tag")
//   String? statusTag;
//   @JsonKey(name: "addon_sizes")
//   List<dynamic>? addonSizes;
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
//     this.itemName,
//     this.itemAmount,
//     this.itemQuantity,
//     this.fulfillmentUid,
//     this.state,
//     this.statusTag,
//     this.addonSizes,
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
// class TotalOrder {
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
//   @JsonKey(name: "order_item_array")
//   String? orderItemArray;
//   @JsonKey(name: "additional_note")
//   String? additionalNote;
//   @JsonKey(name: "total_amount")
//   String? totalAmount;
//   @JsonKey(name: "tax")
//   int? tax;
//   @JsonKey(name: "discount_amount")
//   int? discountAmount;
//   @JsonKey(name: "request_unique_id")
//   String? requestUniqueId;
//   @JsonKey(name: "order_placed_at")
//   int? orderPlacedAt;
//   @JsonKey(name: "order_collected_at")
//   int? orderCollectedAt;
//   @JsonKey(name: "status")
//   int? status;
//   @JsonKey(name: "is_timer_completed")
//   int? isTimerCompleted;
//   @JsonKey(name: "order_completed")
//   int? orderCompleted;
//   @JsonKey(name: "square_order_id")
//   String? squareOrderId;
//   @JsonKey(name: "created_at")
//   int? createdAt;
//   @JsonKey(name: "updated_at")
//   int? updatedAt;
//   @JsonKey(name: "loyalty_stamp_id")
//   dynamic loyaltyStampId;
//   @JsonKey(name: "cafe_coupon_order_id")
//   dynamic cafeCouponOrderId;
//   @JsonKey(name: "cafe_coupon_expired_time")
//   int? cafeCouponExpiredTime;
//   @JsonKey(name: "universal_coupon_order_id")
//   dynamic universalCouponOrderId;
//   @JsonKey(name: "universal_coupon_expired_time")
//   int? universalCouponExpiredTime;
//   @JsonKey(name: "transaction_id")
//   String? transactionId;
//   @JsonKey(name: "service_charge")
//   double? serviceCharge;
//   @JsonKey(name: "other_charge")
//   int? otherCharge;
//   @JsonKey(name: "estimated_arival_time")
//   String? estimatedArivalTime;
//   @JsonKey(name: "is_individual_order")
//   int? isIndividualOrder;
//   @JsonKey(name: "processed_order_items_array")
//   String? processedOrderItemsArray;
//   @JsonKey(name: "refunded_order_items_array")
//   dynamic refundedOrderItemsArray;
//   @JsonKey(name: "prepared_order_items_array")
//   dynamic preparedOrderItemsArray;
//   @JsonKey(name: "refunded_amount")
//   String? refundedAmount;
//   @JsonKey(name: "order_status")
//   dynamic orderStatus;
//   @JsonKey(name: "refund_status")
//   dynamic refundStatus;
//   @JsonKey(name: "is_full_order_cancelled")
//   int? isFullOrderCancelled;
//   @JsonKey(name: "creator_name")
//   String? creatorName;
//   @JsonKey(name: "user")
//   User? user;

//   TotalOrder({
//     this.id,
//     this.orderNumber,
//     this.userId,
//     this.cafeId,
//     this.groupId,
//     this.groupCoffeeRunId,
//     this.isMainOrder,
//     this.orderItemArray,
//     this.additionalNote,
//     this.totalAmount,
//     this.tax,
//     this.discountAmount,
//     this.requestUniqueId,
//     this.orderPlacedAt,
//     this.orderCollectedAt,
//     this.status,
//     this.isTimerCompleted,
//     this.orderCompleted,
//     this.squareOrderId,
//     this.createdAt,
//     this.updatedAt,
//     this.loyaltyStampId,
//     this.cafeCouponOrderId,
//     this.cafeCouponExpiredTime,
//     this.universalCouponOrderId,
//     this.universalCouponExpiredTime,
//     this.transactionId,
//     this.serviceCharge,
//     this.otherCharge,
//     this.estimatedArivalTime,
//     this.isIndividualOrder,
//     this.processedOrderItemsArray,
//     this.refundedOrderItemsArray,
//     this.preparedOrderItemsArray,
//     this.refundedAmount,
//     this.orderStatus,
//     this.refundStatus,
//     this.isFullOrderCancelled,
//     this.creatorName,
//     this.user,
//   });

//   factory TotalOrder.fromJson(Map<String, dynamic> json) => _$TotalOrderFromJson(json);

//   Map<String, dynamic> toJson() => _$TotalOrderToJson(this);
// }

// @JsonSerializable()
// class User {
//   @JsonKey(name: "id")
//   int? id;
//   @JsonKey(name: "name")
//   String? name;

//   User({
//     this.id,
//     this.name,
//   });

//   factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

//   Map<String, dynamic> toJson() => _$UserToJson(this);
// }

import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';
part 'group_coffe.g.dart';

GroupCoffeRun groupCoffeRunFromJson(String? str) => GroupCoffeRun.fromJson(json.decode(str ?? ""));

String? groupCoffeRunToJson(GroupCoffeRun data) => json.encode(data.toJson());

@JsonSerializable()
class GroupCoffeRun {
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "message")
  String? message;
  @JsonKey(name: "orders")
  List<Order>? orders;
  @JsonKey(name: "total_orders")
  List<TotalOrder>? totalOrders;

  GroupCoffeRun({
    this.status,
    this.message,
    this.orders,
    this.totalOrders,
  });

  factory GroupCoffeRun.fromJson(Map<String, dynamic> json) => _$GroupCoffeRunFromJson(json);
  Map<String, dynamic> toJson() => _$GroupCoffeRunToJson(this);
}

@JsonSerializable()
class Order {
  @JsonKey(name: "item_name")
  String? itemName;
  @JsonKey(name: "item_amount")
  int? itemAmount;
  @JsonKey(name: "item_quantity")
  int? itemQuantity;
  @JsonKey(name: "fulfillment_uid")
  String? fulfillmentUid;
  @JsonKey(name: "state")
  String? state;
  @JsonKey(name: "status_tag")
  String? statusTag;
  @JsonKey(name: "addon_sizes")
  List<dynamic>? addonSizes;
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
    this.itemName,
    this.itemAmount,
    this.itemQuantity,
    this.fulfillmentUid,
    this.state,
    this.statusTag,
    this.addonSizes,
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
class TotalOrder {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "order_number")
  String? orderNumber;
  @JsonKey(name: "user_id")
  int? userId;
  @JsonKey(name: "cafe_id")
  int? cafeId;
  @JsonKey(name: "group_id")
  int? groupId;
  @JsonKey(name: "group_coffee_run_id")
  String? groupCoffeeRunId;
  @JsonKey(name: "is_main_order")
  int? isMainOrder;
  @JsonKey(name: "order_item_array")
  String? orderItemArray;
  @JsonKey(name: "additional_note")
  String? additionalNote;
  @JsonKey(name: "total_amount")
  String? totalAmount;
  @JsonKey(name: "tax")
  int? tax;
  @JsonKey(name: "discount_amount")
  int? discountAmount;
  @JsonKey(name: "request_unique_id")
  String? requestUniqueId;
  @JsonKey(name: "order_placed_at")
  int? orderPlacedAt;
  @JsonKey(name: "order_collected_at")
  int? orderCollectedAt;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "is_timer_completed")
  int? isTimerCompleted;
  @JsonKey(name: "order_completed")
  int? orderCompleted;
  @JsonKey(name: "square_order_id")
  String? squareOrderId;
  @JsonKey(name: "created_at")
  int? createdAt;
  @JsonKey(name: "updated_at")
  int? updatedAt;
  @JsonKey(name: "loyalty_stamp_id")
  dynamic loyaltyStampId;
  @JsonKey(name: "cafe_coupon_order_id")
  dynamic cafeCouponOrderId;
  @JsonKey(name: "cafe_coupon_expired_time")
  int? cafeCouponExpiredTime;
  @JsonKey(name: "universal_coupon_order_id")
  dynamic universalCouponOrderId;
  @JsonKey(name: "universal_coupon_expired_time")
  int? universalCouponExpiredTime;
  @JsonKey(name: "transaction_id")
  String? transactionId;
  @JsonKey(name: "service_charge")
  double? serviceCharge;
  @JsonKey(name: "other_charge")
  int? otherCharge;
  @JsonKey(name: "estimated_arival_time")
  String? estimatedArivalTime;
  @JsonKey(name: "is_individual_order")
  int? isIndividualOrder;
  @JsonKey(name: "processed_order_items_array")
  String? processedOrderItemsArray;
  @JsonKey(name: "refunded_order_items_array")
  dynamic refundedOrderItemsArray;
  @JsonKey(name: "prepared_order_items_array")
  dynamic preparedOrderItemsArray;
  @JsonKey(name: "refunded_amount")
  String? refundedAmount;
  @JsonKey(name: "order_status")
  dynamic orderStatus;
  @JsonKey(name: "refund_status")
  dynamic refundStatus;
  @JsonKey(name: "is_full_order_cancelled")
  int? isFullOrderCancelled;
  @JsonKey(name: "creator_name")
  String? creatorName;
  @JsonKey(name: "user")
  User? user;

  TotalOrder({
    this.id,
    this.orderNumber,
    this.userId,
    this.cafeId,
    this.groupId,
    this.groupCoffeeRunId,
    this.isMainOrder,
    this.orderItemArray,
    this.additionalNote,
    this.totalAmount,
    this.tax,
    this.discountAmount,
    this.requestUniqueId,
    this.orderPlacedAt,
    this.orderCollectedAt,
    this.status,
    this.isTimerCompleted,
    this.orderCompleted,
    this.squareOrderId,
    this.createdAt,
    this.updatedAt,
    this.loyaltyStampId,
    this.cafeCouponOrderId,
    this.cafeCouponExpiredTime,
    this.universalCouponOrderId,
    this.universalCouponExpiredTime,
    this.transactionId,
    this.serviceCharge,
    this.otherCharge,
    this.estimatedArivalTime,
    this.isIndividualOrder,
    this.processedOrderItemsArray,
    this.refundedOrderItemsArray,
    this.preparedOrderItemsArray,
    this.refundedAmount,
    this.orderStatus,
    this.refundStatus,
    this.isFullOrderCancelled,
    this.creatorName,
    this.user,
  });

  factory TotalOrder.fromJson(Map<String, dynamic> json) => _$TotalOrderFromJson(json);
  Map<String, dynamic> toJson() => _$TotalOrderToJson(this);
}

@JsonSerializable()
class User {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name")
  String? name;

  User({
    this.id,
    this.name,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);
}
