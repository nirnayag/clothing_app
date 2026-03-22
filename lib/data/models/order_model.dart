import 'user_model.dart';
import 'product_model.dart';

class OrderItem {
  final String id;
  final String product;
  final String name;
  final String? variant;
  final int quantity;
  final double price;
  final String? image;

  OrderItem({
    required this.id,
    required this.product,
    required this.name,
    this.variant,
    required this.quantity,
    required this.price,
    this.image,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    // Handle product which could be a full object, ID reference, or name
    String productId = '';
    String productName = '';
    String? productImage;
    
    if (json['product'] != null) {
      if (json['product'] is Map<String, dynamic>) {
        // Product is a full object
        final productObj = json['product'] as Map<String, dynamic>;
        productId = productObj['_id'] ?? productObj['id'] ?? '';
        productName = productObj['name'] ?? '';
        if (productObj['images'] != null && productObj['images'] is List && (productObj['images'] as List).isNotEmpty) {
          if ((productObj['images'] as List).first is String) {
            productImage = (productObj['images'] as List).first;
          } else if ((productObj['images'] as List).first is Map<String, dynamic>) {
            productImage = ((productObj['images'] as List).first as Map<String, dynamic>)['url'];
          }
        }
      } else {
        // Product is just an ID
        productId = json['product'].toString();
      }
    }
    
    // Use provided name or fallback to product name
    final itemName = json['name'] ?? productName;
    
    // Use provided image or fallback to product image
    final itemImage = json['image'] ?? productImage;

    return OrderItem(
      id: json['_id'] ?? json['id'] ?? '',
      product: productId,
      name: itemName,
      variant: json['variant']?.toString(),
      quantity: json['quantity'] ?? 1,
      price: (json['price'] ?? 0).toDouble(),
      image: itemImage,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'product': product,
      'name': name,
      'variant': variant,
      'quantity': quantity,
      'price': price,
      'image': image,
      // For backward compatibility
      'id': id,
      'size': variant ?? '',
      'color': '',
    };
  }
  
  // For backward compatibility
  Product get productObj => Product.empty().copyWith(id: product, name: name);
  String get size => variant ?? '';
  String get color => '';
}

class PaymentResult {
  final String id;
  final String status;
  final String updateTime;
  final String email;

  PaymentResult({
    required this.id,
    required this.status,
    required this.updateTime,
    required this.email,
  });

  factory PaymentResult.fromJson(Map<String, dynamic> json) {
    return PaymentResult(
      id: json['id'] ?? '',
      status: json['status'] ?? '',
      updateTime: json['updateTime'] ?? '',
      email: json['email'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'status': status,
      'updateTime': updateTime,
      'email': email,
    };
  }
}

class Order {
  final String id;
  final String orderNumber;
  final String user;
  final List<OrderItem> items;
  final Address shippingAddress;
  final String paymentMethod;
  final PaymentResult? paymentResult;
  final double itemsPrice;
  final double taxPrice;
  final double shippingPrice;
  final double totalPrice;
  final bool isPaid;
  final DateTime? paidAt;
  final bool isDelivered;
  final DateTime? deliveredAt;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;

  Order({
    required this.id,
    required this.orderNumber,
    required this.user,
    required this.items,
    required this.shippingAddress,
    required this.paymentMethod,
    this.paymentResult,
    required this.itemsPrice,
    required this.taxPrice,
    required this.shippingPrice,
    required this.totalPrice,
    required this.isPaid,
    this.paidAt,
    required this.isDelivered,
    this.deliveredAt,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    // Parse items
    List<OrderItem> orderItems = [];
    if (json['items'] != null && json['items'] is List) {
      orderItems = List<OrderItem>.from(
        (json['items'] as List).map((x) => OrderItem.fromJson(x))
      );
    }
    
    // Parse payment result
    PaymentResult? paymentResultObj;
    if (json['paymentResult'] != null && json['paymentResult'] is Map<String, dynamic>) {
      paymentResultObj = PaymentResult.fromJson(json['paymentResult']);
    }

    return Order(
      id: json['_id'] ?? json['id'] ?? '',
      orderNumber: json['orderNumber'] ?? '',
      user: json['user'] ?? '',
      items: orderItems,
      shippingAddress: json['shippingAddress'] != null
          ? Address.fromJson(json['shippingAddress'])
          : Address.empty(),
      paymentMethod: json['paymentMethod'] ?? 'card',
      paymentResult: paymentResultObj,
      itemsPrice: (json['itemsPrice'] ?? 0).toDouble(),
      taxPrice: (json['taxPrice'] ?? 0).toDouble(),
      shippingPrice: (json['shippingPrice'] ?? 0).toDouble(),
      totalPrice: (json['totalPrice'] ?? 0).toDouble(),
      isPaid: json['isPaid'] ?? false,
      paidAt: json['paidAt'] != null ? DateTime.parse(json['paidAt']) : null,
      isDelivered: json['isDelivered'] ?? false,
      deliveredAt: json['deliveredAt'] != null
          ? DateTime.parse(json['deliveredAt'])
          : null,
      status: json['status'] ?? 'pending',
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
      'orderNumber': orderNumber,
      'user': user,
      'items': items.map((x) => x.toJson()).toList(),
      'shippingAddress': shippingAddress.toJson(),
      'paymentMethod': paymentMethod,
      'paymentResult': paymentResult?.toJson(),
      'itemsPrice': itemsPrice,
      'taxPrice': taxPrice,
      'shippingPrice': shippingPrice,
      'totalPrice': totalPrice,
      'isPaid': isPaid,
      'paidAt': paidAt?.toIso8601String(),
      'isDelivered': isDelivered,
      'deliveredAt': deliveredAt?.toIso8601String(),
      'status': status,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      // For backward compatibility
      'id': id,
      'subtotal': itemsPrice,
      'tax': taxPrice,
      'shipping': shippingPrice,
      'total': totalPrice,
    };
  }
  
  // For backward compatibility
  double get subtotal => itemsPrice;
  double get tax => taxPrice;
  double get shipping => shippingPrice;
  double get total => totalPrice;
  
  factory Order.empty() {
    return Order(
      id: '',
      orderNumber: '',
      user: '',
      items: [],
      shippingAddress: Address.empty(),
      paymentMethod: '',
      itemsPrice: 0,
      taxPrice: 0,
      shippingPrice: 0,
      totalPrice: 0,
      isPaid: false,
      isDelivered: false,
      status: 'pending',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }
}

class CreateOrderRequest {
  final Address shippingAddress;
  final String paymentMethod;

  CreateOrderRequest({
    required this.shippingAddress,
    required this.paymentMethod,
  });

  Map<String, dynamic> toJson() {
    return {
      'shippingAddress': shippingAddress.toJson(),
      'paymentMethod': paymentMethod,
    };
  }
}
