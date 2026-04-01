import 'cart_item_model.dart';

enum OrderStatus {
  received,
  confirmed,
  preparing,
  ready,
  delivered,
  cancelled,
}

class OrderModel {
  final String id;
  final List<CartItemModel> items;
  final double totalAmount;
  final OrderStatus status;
  final DateTime createdAt;
  final DateTime? estimatedDelivery;
  final String? deliveryAddress;
  final String orderType;

  OrderModel({
    required this.id,
    required this.items,
    required this.totalAmount,
    this.status = OrderStatus.received,
    required this.createdAt,
    this.estimatedDelivery,
    this.deliveryAddress,
    this.orderType = 'Dine-in',
  });

  OrderModel copyWith({
    String? id,
    List<CartItemModel>? items,
    double? totalAmount,
    OrderStatus? status,
    DateTime? createdAt,
    DateTime? estimatedDelivery,
    String? deliveryAddress,
    String? orderType,
  }) {
    return OrderModel(
      id: id ?? this.id,
      items: items ?? this.items,
      totalAmount: totalAmount ?? this.totalAmount,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      estimatedDelivery: estimatedDelivery ?? this.estimatedDelivery,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      orderType: orderType ?? this.orderType,
    );
  }

  bool get canCancel => status == OrderStatus.received || status == OrderStatus.confirmed;

  String get statusText {
    switch (status) {
      case OrderStatus.received:
        return 'Order Received';
      case OrderStatus.confirmed:
        return 'Order Confirmed';
      case OrderStatus.preparing:
        return 'Preparing';
      case OrderStatus.ready:
        return 'Ready for Pickup';
      case OrderStatus.delivered:
        return 'Delivered';
      case OrderStatus.cancelled:
        return 'Cancelled';
    }
  }
}