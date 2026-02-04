class AddonSize {
  String? name;
  int? price;

  AddonSize({this.name, this.price});

  factory AddonSize.fromJson(Map<String, dynamic> json) {
    return AddonSize(
      name: json['name'],
      price: json['price'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'price': price,
    };
  }
}

// class Orders {
//   int? itemId;
//   int? cafeMenuId;
//   String? itemName;
//   String? itemSize;
//   String? itemType;
//   String? itemImage;
//   List<AddonSize>? addonSizes;
//   int? itemAmount;
//   String? itemCategory;
//   int? itemQuantity;
//   String? itemDescription;
//   int? isSuggestedItem;

//   Orders({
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
//   });

//   factory Orders.fromJson(Map<String, dynamic> json) {
//     return Orders(
//       itemId: json['item_id'],
//       cafeMenuId: json['cafe_menu_id'],
//       itemName: json['item_name'],
//       itemSize: json['item_size'],
//       itemType: json['item_type'],
//       itemImage: json['item_image'],
//       addonSizes: json['addon_sizes'] != null
//           ? (json['addon_sizes'] as List).map((v) => AddonSize.fromJson(v)).toList()
//           : [],
//       itemAmount: json['item_amount'],
//       itemCategory: json['item_category'],
//       itemQuantity: json['item_quantity'],
//       itemDescription: json['item_description'],
//       isSuggestedItem: json['is_suggested_item'],
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'item_id': itemId,
//       'cafe_menu_id': cafeMenuId,
//       'item_name': itemName,
//       'item_size': itemSize,
//       'item_type': itemType,
//       'item_image': itemImage,
//       'addon_sizes': addonSizes?.map((v) => v.toJson()).toList(),
//       'item_amount': itemAmount,
//       'item_category': itemCategory,
//       'item_quantity': itemQuantity,
//       'item_description': itemDescription,
//       'is_suggested_item': isSuggestedItem,
//     };
//   }
// }
class Orders {
  int? itemId;
  int? cafeMenuId;
  String? itemName;
  String? itemSize;
  String? itemType;
  String? itemImage;
  List<AddonSize>? addonSizes;
  int? itemAmount;
  String? itemCategory;
  int? itemQuantity;
  String? itemDescription;
  int? isSuggestedItem;

  // NEW FIELDS from group order response
  String? fulfillmentUid;
  String? prepared;
  String? statusTag;
  int? customerId;
  String? customerName;
  String? creatorName;
  String? requestUniqueId;
  String? orderNumber;

  Orders({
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

  factory Orders.fromJson(Map<String, dynamic> json) {
    return Orders(
      itemId: json['item_id'],
      cafeMenuId: json['cafe_menu_id'],
      itemName: json['item_name'],
      itemSize: json['item_size'],
      itemType: json['item_type'],
      itemImage: json['item_image'],
      addonSizes: json['addon_sizes'] != null
          ? (json['addon_sizes'] as List).map((v) => AddonSize.fromJson(v)).toList()
          : [],
      itemAmount: json['item_amount'],
      itemCategory: json['item_category'],
      itemQuantity: json['item_quantity'],
      itemDescription: json['item_description'],
      isSuggestedItem: json['is_suggested_item'],
      // NEW MAPPINGS
      fulfillmentUid: json['fulfillment_uid'],
      prepared: json['prepared'],
      statusTag: json['status_tag'],
      customerId: json['customer_id'],
      customerName: json['customer_name'],
      creatorName: json['creator_name'],
      requestUniqueId: json['request_unique_id'],
      orderNumber: json['order_number'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'item_id': itemId,
      'cafe_menu_id': cafeMenuId,
      'item_name': itemName,
      'item_size': itemSize,
      'item_type': itemType,
      'item_image': itemImage,
      'addon_sizes': addonSizes?.map((v) => v.toJson()).toList(),
      'item_amount': itemAmount,
      'item_category': itemCategory,
      'item_quantity': itemQuantity,
      'item_description': itemDescription,
      'is_suggested_item': isSuggestedItem,
      'fulfillment_uid': fulfillmentUid,
      'prepared': prepared,
      'status_tag': statusTag,
      'customer_id': customerId,
      'customer_name': customerName,
      'creator_name': creatorName,
      'request_unique_id': requestUniqueId,
      'order_number': orderNumber,
    };
  }
}

// class OrderDetails {
//   String? status;
//   String? message;
//   List<Orders>? orders;

//   OrderDetails({this.status, this.message, this.orders});

//   factory OrderDetails.fromJson(Map<String, dynamic> json) {
//     return OrderDetails(
//       status: json['status'],
//       message: json['message'],
//       orders: json['orders'] != null
//           ? (json['orders'] as List).map((v) => Orders.fromJson(v)).toList()
//           : [],
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'status': status,
//       'message': message,
//       'orders': orders?.map((v) => v.toJson()).toList(),
//     };
//   }
// }

class OrderTotal {
  int? id;
  String? orderNumber;
  int? userId;
  int? cafeId;
  int? groupId;
  String? groupCoffeeRunId;
  int? isMainOrder;
  String? totalAmount;
  String? requestUniqueId;
  int? status;
  String? creatorName;
  dynamic user; // Can be Map or custom User class

  OrderTotal({
    this.id,
    this.orderNumber,
    this.userId,
    this.cafeId,
    this.groupId,
    this.groupCoffeeRunId,
    this.isMainOrder,
    this.totalAmount,
    this.requestUniqueId,
    this.status,
    this.creatorName,
    this.user,
  });

  factory OrderTotal.fromJson(Map<String, dynamic> json) {
    return OrderTotal(
      id: json['id'],
      orderNumber: json['order_number'],
      userId: json['user_id'],
      cafeId: json['cafe_id'],
      groupId: json['group_id'],
      groupCoffeeRunId: json['group_coffee_run_id'],
      isMainOrder: json['is_main_order'],
      totalAmount: json['total_amount'],
      requestUniqueId: json['request_unique_id'],
      status: json['status'],
      creatorName: json['creator_name'],
      user: json['user'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'order_number': orderNumber,
      'user_id': userId,
      'cafe_id': cafeId,
      'group_id': groupId,
      'group_coffee_run_id': groupCoffeeRunId,
      'is_main_order': isMainOrder,
      'total_amount': totalAmount,
      'request_unique_id': requestUniqueId,
      'status': status,
      'creator_name': creatorName,
      'user': user,
    };
  }
}

class OrderDetails {
  String? status;
  String? message;
  List<Orders>? orders;
  List<OrderTotal>? totalOrders;

  OrderDetails({
    this.status,
    this.message,
    this.orders,
    this.totalOrders,
  });

  factory OrderDetails.fromJson(Map<String, dynamic> json) {
    return OrderDetails(
      status: json['status'],
      message: json['message'],
      orders: json['orders'] != null
          ? (json['orders'] as List).map((v) => Orders.fromJson(v)).toList()
          : [],
      totalOrders: json['total_orders'] != null
          ? (json['total_orders'] as List).map((v) => OrderTotal.fromJson(v)).toList()
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'orders': orders?.map((v) => v.toJson()).toList(),
      'total_orders': totalOrders?.map((v) => v.toJson()).toList(),
    };
  }
}
