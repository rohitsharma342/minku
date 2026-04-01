import 'cart_item_model.dart';

enum OrderStatus {
  received,
  confirmed,
  preparing,
  ready,
  outForDelivery,
  delivered,
  cancelled,
}

class OrderModel {
  final String id;
  final List<CartItemModel> items;
  final double totalAmount;
  final OrderStatus status;
  final DateTime orderTime;
  final DateTime? estimatedDeliveryTime;
  final String deliveryAddress;
  final String paymentMethod;

  OrderModel({
    required this.id,
    required this.items,
    required this.totalAmount,
    required this.status,
    required this.orderTime,
    this.estimatedDeliveryTime,
    required this.deliveryAddress,
    required this.paymentMethod,
  });

  OrderModel copyWith({
    String? id,
    List<CartItemModel>? items,
    double? totalAmount,
    OrderStatus? status,
    DateTime? orderTime,
    DateTime? estimatedDeliveryTime,
    String? deliveryAddress,
    String? paymentMethod,
  }) {
    return OrderModel(
      id: id ?? this.id,
      items: items ?? this.items,
      totalAmount: totalAmount ?? this.totalAmount,
      status: status ?? this.status,
      orderTime: orderTime ?? this.orderTime,
      estimatedDeliveryTime: estimatedDeliveryTime ?? this.estimatedDeliveryTime,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      paymentMethod: paymentMethod ?? this.paymentMethod,
    );
  }

  bool get canBeCancelled => status == OrderStatus.received || status == OrderStatus.confirmed;
}