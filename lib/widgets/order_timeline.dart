import 'package:flutter/material.dart';
import '../config/theme.dart';
import '../models/order_model.dart';

class OrderTimeline extends StatelessWidget {
  final OrderStatus status;

  const OrderTimeline({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final steps = [
      _TimelineStep(
        title: 'Order Received',
        icon: Icons.inbox_outlined,
        isCompleted: _isStepCompleted(OrderStatus.received),
        isActive: status == OrderStatus.received,
      ),
      _TimelineStep(
        title: 'Confirmed',
        icon: Icons.check_circle_outline,
        isCompleted: _isStepCompleted(OrderStatus.confirmed),
        isActive: status == OrderStatus.confirmed,
      ),
      _TimelineStep(
        title: 'Preparing',
        icon: Icons.restaurant_outlined,
        isCompleted: _isStepCompleted(OrderStatus.preparing),
        isActive: status == OrderStatus.preparing,
      ),
      _TimelineStep(
        title: 'Ready',
        icon: Icons.takeout_dining_outlined,
        isCompleted: _isStepCompleted(OrderStatus.ready),
        isActive: status == OrderStatus.ready,
      ),
      _TimelineStep(
        title: 'Out for Delivery',
        icon: Icons.delivery_dining_outlined,
        isCompleted: _isStepCompleted(OrderStatus.outForDelivery),
        isActive: status == OrderStatus.outForDelivery,
      ),
      _TimelineStep(
        title: 'Delivered',
        icon: Icons.check_circle,
        isCompleted: _isStepCompleted(OrderStatus.delivered),
        isActive: status == OrderStatus.delivered,
      ),
    ];

    if (status == OrderStatus.cancelled) {
      return Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppTheme.errorColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.errorColor.withOpacity(0.3)),
        ),
        child: const Row(
          children: [
            Icon(Icons.cancel_outlined, color: AppTheme.errorColor, size: 32),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Order Cancelled',
                    style: TextStyle(
                      color: AppTheme.errorColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'This order has been cancelled',
                    style: TextStyle(color: AppTheme.textSecondary),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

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
            'Order Progress',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 20),
          ...List.generate(steps.length, (index) {
            final step = steps[index];
            final isLast = index == steps.length - 1;
            return _buildTimelineItem(step, isLast);
          }),
        ],
      ),
    );
  }

  bool _isStepCompleted(OrderStatus stepStatus) {
    final statusOrder = [
      OrderStatus.received,
      OrderStatus.confirmed,
      OrderStatus.preparing,
      OrderStatus.ready,
      OrderStatus.outForDelivery,
      OrderStatus.delivered,
    ];
    return statusOrder.indexOf(status) >= statusOrder.indexOf(stepStatus);
  }

  Widget _buildTimelineItem(_TimelineStep step, bool isLast) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: step.isCompleted
                    ? AppTheme.successColor
                    : step.isActive
                        ? AppTheme.primaryColor
                        : AppTheme.cardColor,
                shape: BoxShape.circle,
              ),
              child: Icon(
                step.isCompleted ? Icons.check : step.icon,
                color: step.isCompleted || step.isActive
                    ? Colors.white
                    : AppTheme.textSecondary,
                size: 18,
              ),
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 30,
                color: step.isCompleted
                    ? AppTheme.successColor
                    : AppTheme.cardColor,
              ),
          ],
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              step.title,
              style: TextStyle(
                color: step.isCompleted || step.isActive
                    ? AppTheme.textPrimary
                    : AppTheme.textSecondary,
                fontWeight: step.isActive ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _TimelineStep {
  final String title;
  final IconData icon;
  final bool isCompleted;
  final bool isActive;

  _TimelineStep({
    required this.title,
    required this.icon,
    required this.isCompleted,
    required this.isActive,
  });
}