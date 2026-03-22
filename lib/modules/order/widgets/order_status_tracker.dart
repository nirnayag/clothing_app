import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';

class OrderStatusTracker extends StatelessWidget {
  final String status;

  const OrderStatusTracker({
    Key? key,
    required this.status,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final currentStep = _getStepFromStatus(status);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Order Status',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            _buildStatusStep(
              context,
              1,
              'Order Placed',
              'Your order has been placed',
              currentStep >= 1,
            ),
            _buildStatusConnector(currentStep >= 2),
            _buildStatusStep(
              context,
              2,
              'Processing',
              'Your order is being processed',
              currentStep >= 2,
            ),
            _buildStatusConnector(currentStep >= 3),
            _buildStatusStep(
              context,
              3,
              'Shipped',
              'Your order has been shipped',
              currentStep >= 3,
            ),
            _buildStatusConnector(currentStep >= 4),
            _buildStatusStep(
              context,
              4,
              'Delivered',
              'Your order has been delivered',
              currentStep >= 4,
            ),
          ],
        ),
      ],
    );
  }

  int _getStepFromStatus(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return 1;
      case 'processing':
        return 2;
      case 'shipped':
        return 3;
      case 'delivered':
        return 4;
      default:
        return 1;
    }
  }

  Widget _buildStatusStep(
    BuildContext context,
    int step,
    String title,
    String subtitle,
    bool isCompleted,
  ) {
    return Expanded(
      child: Column(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isCompleted ? AppTheme.primaryColor : Colors.grey.shade300,
            ),
            child: Center(
              child: isCompleted
                  ? const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 16,
                    )
                  : Text(
                      '$step',
                      style: TextStyle(
                        color: isCompleted ? Colors.white : Colors.grey.shade700,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontWeight: isCompleted ? FontWeight.bold : FontWeight.normal,
                  color: isCompleted ? AppTheme.primaryColor : Colors.grey.shade700,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.grey.shade600,
                  fontSize: 10,
                ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildStatusConnector(bool isActive) {
    return Container(
      width: 30,
      height: 2,
      color: isActive ? AppTheme.primaryColor : Colors.grey.shade300,
    );
  }
}
