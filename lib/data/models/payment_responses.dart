import 'payment_model.dart';

/// Base class for all payment-related API responses
class BasePaymentResponse {
  final bool success;
  final String message;

  BasePaymentResponse({
    required this.success,
    required this.message,
  });

  factory BasePaymentResponse.fromJson(Map<String, dynamic> json) {
    return BasePaymentResponse(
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

/// Response for the create payment intent endpoint
/// POST /api/v1/payments/create-payment-intent
class CreatePaymentIntentResponse extends BasePaymentResponse {
  final String clientSecret;
  final double amount;

  CreatePaymentIntentResponse({
    required bool success,
    required String message,
    required this.clientSecret,
    required this.amount,
  }) : super(success: success, message: message);

  factory CreatePaymentIntentResponse.fromJson(Map<String, dynamic> json) {
    return CreatePaymentIntentResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      clientSecret: json['clientSecret'] ?? '',
      amount: (json['amount'] ?? 0).toDouble(),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final baseJson = super.toJson();
    return {
      ...baseJson,
      'clientSecret': clientSecret,
      'amount': amount,
    };
  }
}

/// Response for the verify payment endpoint
/// POST /api/v1/payments/verify
class VerifyPaymentResponse extends BasePaymentResponse {
  final Payment? data;

  VerifyPaymentResponse({
    required bool success,
    required String message,
    this.data,
  }) : super(success: success, message: message);

  factory VerifyPaymentResponse.fromJson(Map<String, dynamic> json) {
    return VerifyPaymentResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null ? Payment.fromJson(json['data']) : null,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final baseJson = super.toJson();
    return {
      ...baseJson,
      'data': data?.toJson(),
    };
  }
}

/// Response for the get payment methods endpoint
/// GET /api/v1/payments/methods
class GetPaymentMethodsResponse extends BasePaymentResponse {
  final List<PaymentMethod> data;

  GetPaymentMethodsResponse({
    required bool success,
    required String message,
    required this.data,
  }) : super(success: success, message: message);

  factory GetPaymentMethodsResponse.fromJson(Map<String, dynamic> json) {
    List<PaymentMethod> methodsList = [];
    if (json['data'] != null && json['data'] is List) {
      methodsList = List<PaymentMethod>.from(
        (json['data'] as List).map((x) => PaymentMethod.fromJson(x))
      );
    }

    return GetPaymentMethodsResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: methodsList,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final baseJson = super.toJson();
    return {
      ...baseJson,
      'data': data.map((method) => method.toJson()).toList(),
    };
  }
}

/// Payment method model
class PaymentMethod {
  final String id;
  final String name;
  final String description;
  final bool isActive;
  final String? icon;

  PaymentMethod({
    required this.id,
    required this.name,
    required this.description,
    required this.isActive,
    this.icon,
  });

  factory PaymentMethod.fromJson(Map<String, dynamic> json) {
    return PaymentMethod(
      id: json['_id'] ?? json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      isActive: json['isActive'] ?? true,
      icon: json['icon'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'description': description,
      'isActive': isActive,
      'icon': icon,
      // For backward compatibility
      'id': id,
    };
  }
}
