import 'product_model.dart';

class CartItem {
  final String id;
  final Product product;
  final ProductVariant? variant;
  final int quantity;
  final double price;
  final double totalPrice;
  final String name;
  final String? image;

  CartItem({
    required this.id,
    required this.product,
    this.variant,
    required this.quantity,
    required this.price,
    required this.totalPrice,
    String? name,
    this.image,
  }) : name = name ?? product.name;

  factory CartItem.fromJson(Map<String, dynamic> json) {
    // Handle product which could be a full object or just an ID reference
    Product productObj;
    String? productName;
    String? productImage;
    
    if (json['product'] != null) {
      if (json['product'] is Map<String, dynamic>) {
        productObj = Product.fromJson(json['product']);
        productName = productObj.name;
        productImage = productObj.imageUrl;
      } else {
        // If product is just an ID, create a minimal product
        productObj = Product.empty().copyWith(id: json['product'].toString());
      }
    } else {
      productObj = Product.empty();
    }
    
    // Handle variant which could be a full object or just an ID reference
    ProductVariant? variantObj;
    if (json['variant'] != null) {
      if (json['variant'] is Map<String, dynamic>) {
        variantObj = ProductVariant.fromJson(json['variant']);
      } else {
        // If variant is just an ID, we'll leave it as null
        // The product should have the variant information
      }
    }
    
    // Get name from json or use product name
    final itemName = json['name'] ?? productName ?? '';
    
    // Get image from json or use product image
    final itemImage = json['image'] ?? productImage;

    return CartItem(
      id: json['_id'] ?? json['id'] ?? '',
      product: productObj,
      variant: variantObj,
      quantity: json['quantity'] ?? 1,
      price: (json['price'] ?? 0).toDouble(),
      totalPrice: (json['totalPrice'] ?? 0).toDouble(),
      name: itemName,
      image: itemImage,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'product': product.toJson(),
      'variant': variant?.toJson(),
      'quantity': quantity,
      'price': price,
      'totalPrice': totalPrice,
      'name': name,
      'image': image,
      // For backward compatibility
      'id': id,
      'size': variant?.name ?? '',
      'color': '',
    };
  }

  // For backward compatibility
  String get size => variant?.name ?? '';
  String get color => '';
}

class Cart {
  final String id;
  final String user;
  final List<CartItem> items;
  final int totalItems;
  final double totalPrice;
  final DateTime createdAt;
  final DateTime updatedAt;

  Cart({
    required this.id,
    required this.user,
    required this.items,
    required this.totalItems,
    required this.totalPrice,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Cart.fromJson(Map<String, dynamic> json) {
    List<CartItem> cartItems = [];
    if (json['items'] != null && json['items'] is List) {
      cartItems = List<CartItem>.from(
        (json['items'] as List).map((x) => CartItem.fromJson(x))
      );
    }

    return Cart(
      id: json['_id'] ?? json['id'] ?? '',
      user: json['user'] ?? '',
      items: cartItems,
      totalItems: json['totalItems'] ?? cartItems.length,
      totalPrice: (json['totalPrice'] ?? 0).toDouble(),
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
      'user': user,
      'items': items.map((x) => x.toJson()).toList(),
      'totalItems': totalItems,
      'totalPrice': totalPrice,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      // For backward compatibility
      'id': id,
      'subtotal': totalPrice,
      'tax': 0,
      'shipping': 0,
      'total': totalPrice,
    };
  }

  factory Cart.empty() {
    return Cart(
      id: '',
      user: '',
      items: [],
      totalItems: 0,
      totalPrice: 0,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }
  
  // For backward compatibility
  double get subtotal => totalPrice;
  double get tax => 0;
  double get shipping => 0;
  double get total => totalPrice;
}

class AddToCartRequest {
  final String productId;
  final String? variantId;
  final int quantity;

  AddToCartRequest({
    required this.productId,
    this.variantId,
    required this.quantity,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      'productId': productId,
      'quantity': quantity,
    };
    
    if (variantId != null) {
      data['variantId'] = variantId;
    }
    
    return data;
  }
}

class UpdateCartRequest {
  final String itemId;
  final int quantity;

  UpdateCartRequest({
    required this.itemId,
    required this.quantity,
  });

  Map<String, dynamic> toJson() {
    return {
      'itemId': itemId,
      'quantity': quantity,
    };
  }
}
