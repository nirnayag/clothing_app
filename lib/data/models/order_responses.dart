import 'order_model.dart';

/// Base class for all order-related API responses
class BaseOrderResponse {
  final bool success;
  final String message;

  BaseOrderResponse({
    required this.success,
    required this.message,
  });

  factory BaseOrderResponse.fromJson(Map<String, dynamic> json) {
    return BaseOrderResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
    };
  }
}

/// Response for the get orders endpoint
/// GET /api/v1/orders
class GetOrdersResponse extends BaseOrderResponse {
  final int count;
  final List<Order> data;

  GetOrdersResponse({
    required bool success,
    String message = 'Success',
    required this.count,
    required this.data,
  }) : super(success: success, message: message);

  factory GetOrdersResponse.fromJson(Map<String, dynamic> json) {
    List<Order> ordersList = [];
    if (json['data'] != null && json['data'] is List) {
      ordersList = List<Order>.from(
        (json['data'] as List).map((x) => Order.fromJson(x))
      );
    }

    return GetOrdersResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? 'Success',
      count: json['count'] ?? ordersList.length,
      data: ordersList,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final baseJson = super.toJson();
    return {
      ...baseJson,
      'count': count,
      'data': data.map((order) => order.toJson()).toList(),
    };
  }
}

/// Response for the get order endpoint
/// GET /api/v1/orders/:id
class GetOrderResponse extends BaseOrderResponse {
  final Order data;

  GetOrderResponse({
    required bool success,
    String message = 'Success',
    required this.data,
  }) : super(success: success, message: message);

  factory GetOrderResponse.fromJson(Map<String, dynamic> json) {
    return GetOrderResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? 'Success',
      data: json['data'] != null 
        ? Order.fromJson(json['data']) 
        : Order.empty(),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final baseJson = super.toJson();
    return {
      ...baseJson,
      'data': data.toJson(),
    };
  }
}

/// Response for the create order endpoint
/// POST /api/v1/orders
class CreateOrderResponse extends BaseOrderResponse {
  final Order data;

  CreateOrderResponse({
    required bool success,
    required String message,
    required this.data,
  }) : super(success: success, message: message);

  factory CreateOrderResponse.fromJson(Map<String, dynamic> json) {
    return CreateOrderResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null 
        ? Order.fromJson(json['data']) 
        : Order.empty(),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final baseJson = super.toJson();
    return {
      ...baseJson,
      'data': data.toJson(),
    };
  }
}

/// Response for the update order endpoint
/// PUT /api/v1/orders/:id
class UpdateOrderResponse extends BaseOrderResponse {
  final Order data;

  UpdateOrderResponse({
    required bool success,
    required String message,
    required this.data,
  }) : super(success: success, message: message);

  factory UpdateOrderResponse.fromJson(Map<String, dynamic> json) {
    return UpdateOrderResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null 
        ? Order.fromJson(json['data']) 
        : Order.empty(),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final baseJson = super.toJson();
    return {
      ...baseJson,
      'data': data.toJson(),
    };
  }
}

/// Response for the cancel order endpoint
/// PUT /api/v1/orders/:id/cancel
class CancelOrderResponse extends BaseOrderResponse {
  final Order data;

  CancelOrderResponse({
    required bool success,
    required String message,
    required this.data,
  }) : super(success: success, message: message);

  factory CancelOrderResponse.fromJson(Map<String, dynamic> json) {
    return CancelOrderResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null 
        ? Order.fromJson(json['data']) 
        : Order.empty(),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final baseJson = super.toJson();
    return {
      ...baseJson,
      'data': data.toJson(),
    };
  }
}
