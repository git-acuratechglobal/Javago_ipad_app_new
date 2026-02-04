// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group_coffe.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GroupCoffeRun _$GroupCoffeRunFromJson(Map<String, dynamic> json) =>
    GroupCoffeRun(
      status: json['status'] as String?,
      message: json['message'] as String?,
      orders: (json['orders'] as List<dynamic>?)
          ?.map((e) => Order.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalOrders: (json['total_orders'] as List<dynamic>?)
          ?.map((e) => TotalOrder.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GroupCoffeRunToJson(GroupCoffeRun instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'orders': instance.orders,
      'total_orders': instance.totalOrders,
    };

Order _$OrderFromJson(Map<String, dynamic> json) => Order(
      itemName: json['item_name'] as String?,
      itemAmount: (json['item_amount'] as num?)?.toInt(),
      itemQuantity: (json['item_quantity'] as num?)?.toInt(),
      fulfillmentUid: json['fulfillment_uid'] as String?,
      state: json['state'] as String?,
      statusTag: json['status_tag'] as String?,
      addonSizes: json['addon_sizes'] as List<dynamic>?,
      customerId: (json['customer_id'] as num?)?.toInt(),
      customerName: json['customer_name'] as String?,
      creatorName: json['creator_name'] as String?,
      requestUniqueId: json['request_unique_id'] as String?,
      orderNumber: json['order_number'] as String?,
    );

Map<String, dynamic> _$OrderToJson(Order instance) => <String, dynamic>{
      'item_name': instance.itemName,
      'item_amount': instance.itemAmount,
      'item_quantity': instance.itemQuantity,
      'fulfillment_uid': instance.fulfillmentUid,
      'state': instance.state,
      'status_tag': instance.statusTag,
      'addon_sizes': instance.addonSizes,
      'customer_id': instance.customerId,
      'customer_name': instance.customerName,
      'creator_name': instance.creatorName,
      'request_unique_id': instance.requestUniqueId,
      'order_number': instance.orderNumber,
    };

TotalOrder _$TotalOrderFromJson(Map<String, dynamic> json) => TotalOrder(
      id: (json['id'] as num?)?.toInt(),
      orderNumber: json['order_number'] as String?,
      userId: (json['user_id'] as num?)?.toInt(),
      cafeId: (json['cafe_id'] as num?)?.toInt(),
      groupId: (json['group_id'] as num?)?.toInt(),
      groupCoffeeRunId: json['group_coffee_run_id'] as String?,
      isMainOrder: (json['is_main_order'] as num?)?.toInt(),
      orderItemArray: json['order_item_array'] as String?,
      additionalNote: json['additional_note'] as String?,
      totalAmount: json['total_amount'] as String?,
      tax: (json['tax'] as num?)?.toInt(),
      discountAmount: (json['discount_amount'] as num?)?.toInt(),
      requestUniqueId: json['request_unique_id'] as String?,
      orderPlacedAt: (json['order_placed_at'] as num?)?.toInt(),
      orderCollectedAt: (json['order_collected_at'] as num?)?.toInt(),
      status: (json['status'] as num?)?.toInt(),
      isTimerCompleted: (json['is_timer_completed'] as num?)?.toInt(),
      orderCompleted: (json['order_completed'] as num?)?.toInt(),
      squareOrderId: json['square_order_id'] as String?,
      createdAt: (json['created_at'] as num?)?.toInt(),
      updatedAt: (json['updated_at'] as num?)?.toInt(),
      loyaltyStampId: json['loyalty_stamp_id'],
      cafeCouponOrderId: json['cafe_coupon_order_id'],
      cafeCouponExpiredTime:
          (json['cafe_coupon_expired_time'] as num?)?.toInt(),
      universalCouponOrderId: json['universal_coupon_order_id'],
      universalCouponExpiredTime:
          (json['universal_coupon_expired_time'] as num?)?.toInt(),
      transactionId: json['transaction_id'] as String?,
      serviceCharge: (json['service_charge'] as num?)?.toDouble(),
      otherCharge: (json['other_charge'] as num?)?.toInt(),
      estimatedArivalTime: json['estimated_arival_time'] as String?,
      isIndividualOrder: (json['is_individual_order'] as num?)?.toInt(),
      processedOrderItemsArray: json['processed_order_items_array'] as String?,
      refundedOrderItemsArray: json['refunded_order_items_array'],
      preparedOrderItemsArray: json['prepared_order_items_array'],
      refundedAmount: json['refunded_amount'] as String?,
      orderStatus: json['order_status'],
      refundStatus: json['refund_status'],
      isFullOrderCancelled: (json['is_full_order_cancelled'] as num?)?.toInt(),
      creatorName: json['creator_name'] as String?,
      user: json['user'] == null
          ? null
          : User.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TotalOrderToJson(TotalOrder instance) =>
    <String, dynamic>{
      'id': instance.id,
      'order_number': instance.orderNumber,
      'user_id': instance.userId,
      'cafe_id': instance.cafeId,
      'group_id': instance.groupId,
      'group_coffee_run_id': instance.groupCoffeeRunId,
      'is_main_order': instance.isMainOrder,
      'order_item_array': instance.orderItemArray,
      'additional_note': instance.additionalNote,
      'total_amount': instance.totalAmount,
      'tax': instance.tax,
      'discount_amount': instance.discountAmount,
      'request_unique_id': instance.requestUniqueId,
      'order_placed_at': instance.orderPlacedAt,
      'order_collected_at': instance.orderCollectedAt,
      'status': instance.status,
      'is_timer_completed': instance.isTimerCompleted,
      'order_completed': instance.orderCompleted,
      'square_order_id': instance.squareOrderId,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'loyalty_stamp_id': instance.loyaltyStampId,
      'cafe_coupon_order_id': instance.cafeCouponOrderId,
      'cafe_coupon_expired_time': instance.cafeCouponExpiredTime,
      'universal_coupon_order_id': instance.universalCouponOrderId,
      'universal_coupon_expired_time': instance.universalCouponExpiredTime,
      'transaction_id': instance.transactionId,
      'service_charge': instance.serviceCharge,
      'other_charge': instance.otherCharge,
      'estimated_arival_time': instance.estimatedArivalTime,
      'is_individual_order': instance.isIndividualOrder,
      'processed_order_items_array': instance.processedOrderItemsArray,
      'refunded_order_items_array': instance.refundedOrderItemsArray,
      'prepared_order_items_array': instance.preparedOrderItemsArray,
      'refunded_amount': instance.refundedAmount,
      'order_status': instance.orderStatus,
      'refund_status': instance.refundStatus,
      'is_full_order_cancelled': instance.isFullOrderCancelled,
      'creator_name': instance.creatorName,
      'user': instance.user,
    };

User _$UserFromJson(Map<String, dynamic> json) => User(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
    );

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };
