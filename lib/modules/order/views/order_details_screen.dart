import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../../../routes/app_pages.dart';
import '../controllers/order_controller.dart';
import '../widgets/order_item_card.dart';
import '../widgets/order_status_tracker.dart';

class OrderDetailsScreen extends StatefulWidget {
  const OrderDetailsScreen({Key? key}) : super(key: key);

  @override
  State<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends State<OrderDetailsScreen> {
  final _orderController = Get.find<OrderController>();

  @override
  void initState() {
    super.initState();
    
    if (Get.arguments != null && Get.arguments['orderId'] != null) {
      _orderController.fetchOrderDetails(Get.arguments['orderId']);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Details'),
      ),
      body: Obx(() {
        if (_orderController.isLoading) {
          return const LoadingIndicator();
        }

        final order = _orderController.selectedOrder.value;
        if (order == null) {
          return const Center(
            child: Text('Order not found'),
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildOrderHeader(context, order.id, order.createdAt),
              const SizedBox(height: 24),
              OrderStatusTracker(status: order.status),
              const SizedBox(height: 24),
              _buildSectionTitle(context, 'Items'),
              const SizedBox(height: 12),
              ...order.items.map((item) => OrderItemCard(item: item)).toList(),
              const SizedBox(height: 24),
              _buildSectionTitle(context, 'Shipping Address'),
              const SizedBox(height: 12),
              _buildAddressCard(
                context,
                order.shippingAddress.street,
                order.shippingAddress.city,
                order.shippingAddress.state,
                order.shippingAddress.zipCode,
                order.shippingAddress.country,
                order.shippingAddress.phone,
              ),
              const SizedBox(height: 24),
              _buildSectionTitle(context, 'Payment Information'),
              const SizedBox(height: 12),
              _buildPaymentInfo(
                context,
                order.paymentMethod,
                order.isPaid,
                order.paidAt,
              ),
              const SizedBox(height: 24),
              _buildSectionTitle(context, 'Order Summary'),
              const SizedBox(height: 12),
              _buildOrderSummary(
                context,
                order.subtotal,
                order.tax,
                order.shipping,
                order.total,
              ),
              const SizedBox(height: 24),
              _buildActionButtons(context, order.id),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildOrderHeader(BuildContext context, String orderId, DateTime date) {
    final dateFormat = DateFormat('MMM dd, yyyy');
    final timeFormat = DateFormat('hh:mm a');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Order #${orderId.substring(0, 8)}',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'View Invoice',
                style: TextStyle(
                  color: AppTheme.primaryColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          'Placed on ${dateFormat.format(date)} at ${timeFormat.format(date)}',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey.shade600,
              ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
    );
  }

  Widget _buildAddressCard(
    BuildContext context,
    String street,
    String city,
    String state,
    String zipCode,
    String country,
    String phone,
  ) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              street,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 4),
            Text(
              '$city, $state - $zipCode',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 4),
            Text(
              country,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(
                  Icons.phone,
                  size: 16,
                  color: Colors.grey,
                ),
                const SizedBox(width: 8),
                Text(
                  phone,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentInfo(
    BuildContext context,
    String method,
    bool isPaid,
    DateTime? paidAt,
  ) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  _getPaymentMethodIcon(method),
                  color: AppTheme.primaryColor,
                ),
                const SizedBox(width: 8),
                Text(
                  _getPaymentMethodName(method),
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: isPaid ? Colors.green : Colors.orange,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    isPaid ? 'Paid' : 'Pending',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                if (isPaid && paidAt != null) ...[
                  const SizedBox(width: 8),
                  Text(
                    'on ${DateFormat('MMM dd, yyyy').format(paidAt)}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  IconData _getPaymentMethodIcon(String method) {
    switch (method.toLowerCase()) {
      case 'card':
        return Icons.credit_card;
      case 'upi':
        return Icons.account_balance;
      case 'cod':
        return Icons.money;
      default:
        return Icons.payment;
    }
  }

  String _getPaymentMethodName(String method) {
    switch (method.toLowerCase()) {
      case 'card':
        return 'Credit/Debit Card';
      case 'upi':
        return 'UPI';
      case 'cod':
        return 'Cash on Delivery';
      default:
        return method;
    }
  }

  Widget _buildOrderSummary(
    BuildContext context,
    double subtotal,
    double tax,
    double shipping,
    double total,
  ) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildPriceRow(context, 'Subtotal', '₹${subtotal.toStringAsFixed(0)}'),
            _buildPriceRow(context, 'Tax', '₹${tax.toStringAsFixed(0)}'),
            _buildPriceRow(
              context,
              'Shipping',
              shipping > 0 ? '₹${shipping.toStringAsFixed(0)}' : 'Free',
              valueColor: shipping > 0 ? null : Colors.green,
            ),
            const Divider(height: 24),
            _buildPriceRow(
              context,
              'Total',
              '₹${total.toStringAsFixed(0)}',
              isTotal: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPriceRow(
    BuildContext context,
    String label,
    String value, {
    bool isTotal = false,
    Color? valueColor,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: isTotal
                ? Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    )
                : Theme.of(context).textTheme.bodyMedium,
          ),
          Text(
            value,
            style: isTotal
                ? Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryColor,
                    )
                : Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
                      color: valueColor,
                    ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context, String orderId) {
    return Row(
      children: [
        Expanded(
          child: CustomButton(
            text: 'Continue Shopping',
            onPressed: () => Get.offAllNamed(Routes.HOME),
            type: ButtonType.outline,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: CustomButton(
            text: 'Track Order',
            onPressed: () {
              // Navigate to order tracking screen
            },
            type: ButtonType.primary,
          ),
        ),
      ],
    );
  }
}
