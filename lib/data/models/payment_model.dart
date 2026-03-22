class Payment {
  final String id;
  final String orderId;
  final double amount;
  final String status;
  final String paymentMethod;
  final String? paymentId;
  final String? signature;
  final Map<String, dynamic>? metadata;
  final DateTime createdAt;
  final DateTime updatedAt;

  Payment({
    required this.id,
    required this.orderId,
    required this.amount,
    required this.status,
    required this.paymentMethod,
    this.paymentId,
    this.signature,
    this.metadata,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Payment.fromJson(Map<String, dynamic> json) {
    return Payment(
      id: json['_id'] ?? json['id'] ?? '',
      orderId: json['orderId'] ?? '',
      amount: (json['amount'] ?? 0).toDouble(),
      status: json['status'] ?? 'pending',
      paymentMethod: json['paymentMethod'] ?? 'card',
      paymentId: json['paymentId'],
      signature: json['signature'],
      metadata: json['metadata'] is Map ? Map<String, dynamic>.from(json['metadata']) : null,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'orderId': orderId,
      'amount': amount,
      'status': status,
      'paymentMethod': paymentMethod,
      'paymentId': paymentId,
      'signature': signature,
      'metadata': metadata,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      // For backward compatibility
      'id': id,
    };
  }
  
  factory Payment.empty() {
    return Payment(
      id: '',
      orderId: '',
      amount: 0,
      status: 'pending',
      paymentMethod: '',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }
}

class CreatePaymentIntentRequest {
  final double amount;
  final String currency;
  final String paymentMethodType;

  CreatePaymentIntentRequest({
    required this.amount,
    this.currency = 'inr',
    this.paymentMethodType = 'card',
  });

  Map<String, dynamic> toJson() {
    return {
      'amount': amount,
      'currency': currency,
      'paymentMethodType': paymentMethodType,
    };
  }
}

class VerifyPaymentRequest {
  final String orderId;
  final String paymentId;
  final String signature;

  VerifyPaymentRequest({
    required this.orderId,
    required this.paymentId,
    required this.signature,
  });

  Map<String, dynamic> toJson() {
    return {
      'orderId': orderId,
      'paymentId': paymentId,
      'signature': signature,
    };
  }
}
