import 'package:get/get.dart';

import '../../../core/utils/base_controller.dart';
import '../../../data/models/order_model.dart';
import '../../../services/order_service.dart';

class OrderController extends BaseController {
  final OrderService _orderService;

  final RxList<Order> orders = <Order>[].obs;
  final Rx<Order?> selectedOrder = Rx<Order?>(null);

  OrderController({required OrderService orderService}) : _orderService = orderService;

  @override
  void onInit() {
    super.onInit();
    fetchOrders();
  }

  Future<void> fetchOrders() async {
    startLoading();
    try {
      final response = await _orderService.getOrders();
      if (response.success && response.data != null) {
        orders.value = response.data!;
      } else {
        setError(response.message);
      }
    } catch (e) {
      setError('Failed to fetch orders: $e');
    } finally {
      stopLoading();
    }
  }

  Future<void> fetchOrderDetails(String orderId) async {
    startLoading();
    try {
      final response = await _orderService.getOrder(orderId);
      if (response.success && response.data != null) {
        selectedOrder.value = response.data;
      } else {
        setError(response.message);
        showErrorSnackbar(message: response.message);
      }
    } catch (e) {
      setError('Failed to fetch order details: $e');
      showErrorSnackbar(message: 'Failed to fetch order details');
    } finally {
      stopLoading();
    }
  }
}
