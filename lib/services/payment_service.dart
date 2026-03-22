import 'package:get/get.dart';

import '../core/constants/app_constants.dart';
import '../data/models/api_response.dart';
import '../data/models/payment_model.dart';
import 'api_service_interface.dart';

class PaymentService extends GetxService {
  final ApiServiceInterface _apiService;

  PaymentService({required ApiServiceInterface apiService}) : _apiService = apiService;

  Future<ApiResponse<Payment>> createPayment({
    required String orderId,
    required double amount,
  }) async {
    return await _apiService.post<Payment>(
      AppConstants.createPayment,
      body: {
        'orderId': orderId,
        'amount': amount,
      },
      requiresAuth: true,
      fromJson: (data) => Payment.fromJson(data),
    );
  }

  Future<ApiResponse<Payment>> verifyPayment({
    required String orderId,
    required String paymentId,
    required String signature,
  }) async {
    return await _apiService.post<Payment>(
      AppConstants.verifyPayment,
      body: {
        'orderId': orderId,
        'paymentId': paymentId,
        'signature': signature,
      },
      requiresAuth: true,
      fromJson: (data) => Payment.fromJson(data),
    );
  }

  Future<ApiResponse<List<Payment>>> getPaymentHistory() async {
    return await _apiService.get<List<Payment>>(
      AppConstants.paymentHistory,
      requiresAuth: true,
      fromJson: (data) => List<Payment>.from(
        (data as List).map((x) => Payment.fromJson(x)),
      ),
    );
  }
}
