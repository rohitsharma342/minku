import 'package:flutter/foundation.dart';
import '../models/order_model.dart';
import '../models/cart_item_model.dart';

class OrderProvider with ChangeNotifier {
  final List<OrderModel> _orders = [];
  bool _isLoading = false;

  List<OrderModel> get orders => List.unmodifiable(_orders);
  List<OrderModel> get activeOrders => _orders.where((o) => 
    o.status != OrderStatus.delivered && o.status != OrderStatus.cancelled
  ).toList();
  List<OrderModel> get pastOrders => _orders.where((o) => 
    o.status == OrderStatus.delivered || o.status == OrderStatus.cancelled
  ).toList();
  bool get isLoading => _isLoading;

  Future<OrderModel> placeOrder({
    required List<CartItemModel> items,
    required double totalAmount,
    required String deliveryAddress,
    required String paymentMethod,
  }) async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 2));

    final order = OrderModel(
      id: 'ORD${DateTime.now().millisecondsSinceEpoch}',
      items: List.from(items),
      totalAmount: totalAmount,
      status: OrderStatus.received,
      orderTime: DateTime.now(),
      estimatedDeliveryTime: DateTime.now().add(const Duration(minutes: 45)),
      deliveryAddress: deliveryAddress,
      paymentMethod: paymentMethod,
    );

    _orders.insert(0, order);
    _isLoading = false;
    notifyListeners();

    _simulateOrderProgress(order.id);

    return order;
  }

  void _simulateOrderProgress(String orderId) async {
    final statuses = [
      OrderStatus.confirmed,
      OrderStatus.preparing,
      OrderStatus.ready,
      OrderStatus.outForDelivery,
      OrderStatus.delivered,
    ];

    for (var status in statuses) {
      await Future.delayed(const Duration(seconds: 10));
      updateOrderStatus(orderId, status);
    }
  }

  void updateOrderStatus(String orderId, OrderStatus newStatus) {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index != -1) {
      _orders[index] = _orders[index].copyWith(status: newStatus);
      notifyListeners();
    }
  }

  Future<bool> cancelOrder(String orderId) async {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index != -1 && _orders[index].canBeCancelled) {
      _orders[index] = _orders[index].copyWith(status: OrderStatus.cancelled);
      notifyListeners();
      return true;
    }
    return false;
  }

  OrderModel? getOrderById(String orderId) {
    try {
      return _orders.firstWhere((o) => o.id == orderId);
    } catch (e) {
      return null;
    }
  }
}