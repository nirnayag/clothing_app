import 'package:get/get.dart';

import '../core/constants/app_constants.dart';
import '../data/models/api_response.dart';
import '../data/models/order_model.dart';
import '../data/models/user_model.dart';
import 'api_service_interface.dart';

class OrderService extends GetxService {
  final ApiServiceInterface _apiService;

  OrderService({required ApiServiceInterface apiService}) : _apiService = apiService;

  Future<ApiResponse<Order>> createOrder({
    required Address shippingAddress,
    required String paymentMethod,
  }) async {
    return await _apiService.post<Order>(
      AppConstants.orders,
      body: {
        'shippingAddress': shippingAddress.toJson(),
        'paymentMethod': paymentMethod,
      },
      requiresAuth: true,
      fromJson: (data) => Order.fromJson(data),
    );
  }

  Future<ApiResponse<List<Order>>> getOrders() async {
    return await _apiService.get<List<Order>>(
      AppConstants.orders,
      requiresAuth: true,
      fromJson: (data) => List<Order>.from(
        (data as List).map((x) => Order.fromJson(x)),
      ),
    );
  }

  Future<ApiResponse<Order>> getOrder(String id) async {
    return await _apiService.get<Order>(
      '${AppConstants.orders}/$id',
      requiresAuth: true,
      fromJson: (data) => Order.fromJson(data),
    );
  }

  Future<ApiResponse<Order>> updateOrderStatus(String id, String status) async {
    return await _apiService.put<Order>(
      '${AppConstants.orders}/$id/status',
      body: {'status': status},
      requiresAuth: true,
      fromJson: (data) => Order.fromJson(data),
    );
  }
}
