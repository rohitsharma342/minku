import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../config/theme.dart';
import '../config/routes.dart';
import '../models/order_model.dart';
import '../providers/order_provider.dart';
import '../widgets/order_timeline.dart';
import '../widgets/custom_button.dart';

class OrderStatusScreen extends StatelessWidget {
  final OrderModel order;

  const OrderStatusScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final orderProvider = context.watch<OrderProvider>();
    final currentOrder = orderProvider.getOrderById(order.id) ?? order;

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.backgroundColor,
        title: const Text('Order Status'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pushNamedAndRemoveUntil(
            context,
            AppRoutes.dashboard,
            (route) => false,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildOrderHeader(context, currentOrder),
            const SizedBox(height: 24),
            _buildStatusCard(context, currentOrder),
            const SizedBox(height: 24),
            OrderTimeline(status: currentOrder.status),
            const SizedBox(height: 24),
            _buildOrderDetails(context, currentOrder),
            const SizedBox(height: 24),
            _buildOrderItems(context, currentOrder),
            const SizedBox(height: 24),
            if (currentOrder.canBeCancelled)
              CustomButton(
                text: 'Cancel Order',
                onPressed: () => _showCancelDialog(context, orderProvider, currentOrder),
                backgroundColor: AppTheme.errorColor,
              ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderHeader(BuildContext context, OrderModel order) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.primaryColor.withOpacity(0.3),
            AppTheme.accentColor.withOpacity(0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: AppTheme.primaryColor,
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Icon(
              Icons.receipt_long_outlined,
              color: Colors.white,
              size: 30,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Order #${order.id.substring(order.id.length - 8)}',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 4),
                Text(
                  DateFormat('MMM dd, yyyy • hh:mm a').format(order.orderTime),
                  style: const TextStyle(color: AppTheme.textSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusCard(BuildContext context, OrderModel order) {
    final statusInfo = _getStatusInfo(order.status);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: statusInfo.color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(statusInfo.icon, color: statusInfo.color, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      statusInfo.title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: statusInfo.color,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      statusInfo.description,
                      style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (order.estimatedDeliveryTime != null && order.status != OrderStatus.delivered && order.status != OrderStatus.cancelled) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.cardColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.access_time, color: AppTheme.accentColor, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    'Estimated delivery: ${DateFormat('hh:mm a').format(order.estimatedDeliveryTime!)}',
                    style: const TextStyle(color: AppTheme.accentColor, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildOrderDetails(BuildContext context, OrderModel order) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Delivery Details',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          _buildDetailRow(Icons.location_on_outlined, 'Address', order.deliveryAddress),
          const SizedBox(height: 12),
          _buildDetailRow(Icons.payment_outlined, 'Payment', order.paymentMethod),
        ],
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: AppTheme.textSecondary, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOrderItems(BuildContext context, OrderModel order) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Order Items',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              Text(
                '${order.items.length} items',
                style: const TextStyle(color: AppTheme.textSecondary),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...order.items.map((item) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    image: DecorationImage(
                      image: NetworkImage(item.dish.imageUrl),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.dish.name,
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                      Text(
                        'x${item.quantity}',
                        style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13),
                      ),
                    ],
                  ),
                ),
                Text(
                  '\$${item.totalPrice.toStringAsFixed(2)}',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
          )),
          const Divider(color: AppTheme.textSecondary),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              Text(
                '\$${order.totalAmount.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: AppTheme.primaryColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showCancelDialog(BuildContext context, OrderProvider orderProvider, OrderModel order) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.surfaceColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Cancel Order?'),
        content: const Text('Are you sure you want to cancel this order? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Keep Order'),
          ),
          TextButton(
            onPressed: () async {
              await orderProvider.cancelOrder(order.id);
              if (context.mounted) {
                Navigator.pop(context);
              }
            },
            child: const Text('Cancel Order', style: TextStyle(color: AppTheme.errorColor)),
          ),
        ],
      ),
    );
  }

  _StatusInfo _getStatusInfo(OrderStatus status) {
    switch (status) {
      case OrderStatus.received:
        return _StatusInfo(
          title: 'Order Received',
          description: 'Your order has been received and is being processed.',
          icon: Icons.inbox_outlined,
          color: AppTheme.accentColor,
        );
      case OrderStatus.confirmed:
        return _StatusInfo(
          title: 'Order Confirmed',
          description: 'Your order has been confirmed by the restaurant.',
          icon: Icons.check_circle_outline,
          color: AppTheme.primaryColor,
        );
      case OrderStatus.preparing:
        return _StatusInfo(
          title: 'Preparing',
          description: 'Our chef is preparing your delicious meal.',
          icon: Icons.restaurant_outlined,
          color: AppTheme.warningColor,
        );
      case OrderStatus.ready:
        return _StatusInfo(
          title: 'Ready for Pickup',
          description: 'Your order is ready and will be picked up soon.',
          icon: Icons.takeout_dining_outlined,
          color: AppTheme.successColor,
        );
      case OrderStatus.outForDelivery:
        return _StatusInfo(
          title: 'Out for Delivery',
          description: 'Your order is on its way to you.',
          icon: Icons.delivery_dining_outlined,
          color: AppTheme.accentColor,
        );
      case OrderStatus.delivered:
        return _StatusInfo(
          title: 'Delivered',
          description: 'Your order has been delivered. Enjoy your meal!',
          icon: Icons.check_circle,
          color: AppTheme.successColor,
        );
      case OrderStatus.cancelled:
        return _StatusInfo(
          title: 'Cancelled',
          description: 'This order has been cancelled.',
          icon: Icons.cancel_outlined,
          color: AppTheme.errorColor,
        );
    }
  }
}

class _StatusInfo {
  final String title;
  final String description;
  final IconData icon;
  final Color color;

  _StatusInfo({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });
}