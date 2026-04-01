import 'package:flutter/material.dart';
import '../models/order_model.dart';
import '../models/cart_item_model.dart';

class OrdersProvider with ChangeNotifier {
  final List<OrderModel> _orders = [];
  bool _isLoading = false;

  List<OrderModel> get orders => List.unmodifiable(_orders);
  bool get isLoading => _isLoading;

  List<OrderModel> get recentOrders {
    final sorted = List<OrderModel>.from(_orders);
    sorted.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return sorted.take(5).toList();
  }

  OrderModel? get activeOrder {
    try {
      return _orders.firstWhere(
        (order) => order.status != OrderStatus.delivered && order.status != OrderStatus.cancelled,
      );
    } catch (e) {
      return null;
    }
  }

  Future<OrderModel> placeOrder(List<CartItemModel> items, double totalAmount, {String orderType = 'Dine-in'}) async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    final order = OrderModel(
      id: 'ORD${DateTime.now().millisecondsSinceEpoch}',
      items: List.from(items),
      totalAmount: totalAmount,
      status: OrderStatus.received,
      createdAt: DateTime.now(),
      estimatedDelivery: DateTime.now().add(const Duration(minutes: 30)),
      orderType: orderType,
    );

    _orders.insert(0, order);
    _isLoading = false;
    notifyListeners();

    _simulateOrderProgress(order.id);

    return order;
  }

  void _simulateOrderProgress(String orderId) async {
    await Future.delayed(const Duration(seconds: 5));
    _updateOrderStatus(orderId, OrderStatus.confirmed);

    await Future.delayed(const Duration(seconds: 10));
    _updateOrderStatus(orderId, OrderStatus.preparing);

    await Future.delayed(const Duration(seconds: 15));
    _updateOrderStatus(orderId, OrderStatus.ready);
  }

  void _updateOrderStatus(String orderId, OrderStatus newStatus) {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index != -1 && _orders[index].status != OrderStatus.cancelled) {
      _orders[index] = _orders[index].copyWith(status: newStatus);
      notifyListeners();
    }
  }

  Future<bool> cancelOrder(String orderId) async {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index != -1 && _orders[index].canCancel) {
      _orders[index] = _orders[index].copyWith(status: OrderStatus.cancelled);
      notifyListeners();
      return true;
    }
    return false;
  }

  OrderModel? getOrderById(String id) {
    try {
      return _orders.firstWhere((o) => o.id == id);
    } catch (e) {
      return null;
    }
  }
}