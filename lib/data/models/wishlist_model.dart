import 'product_model.dart';

class WishlistItem {
  final String id;
  final dynamic product; // Can be Product object or just the product ID
  final DateTime addedAt;
  final String? name;
  final double? price;
  final String? image;

  WishlistItem({
    required this.id,
    required this.product,
    required this.addedAt,
    this.name,
    this.price,
    this.image,
  });

  factory WishlistItem.fromJson(Map<String, dynamic> json) {
    // Handle product which could be a full object or just an ID
    dynamic productObj;
    String? productName;
    double? productPrice;
    String? productImage;
    
    if (json['product'] != null) {
      if (json['product'] is Map<String, dynamic>) {
        productObj = Product.fromJson(json['product']);
        productName = productObj.name;
        productPrice = productObj.price;
        if (productObj.images.isNotEmpty) {
          productImage = productObj.images.first.url;
        }
      } else {
        // If product is just an ID, store the ID
        productObj = json['product'].toString();
      }
    } else {
      productObj = '';
    }

    return WishlistItem(
      id: json['_id'] ?? json['id'] ?? '',
      product: productObj,
      addedAt: json['addedAt'] != null
          ? DateTime.parse(json['addedAt'])
          : DateTime.now(),
      name: json['name'] ?? productName,
      price: json['price'] != null ? (json['price']).toDouble() : productPrice,
      image: json['image'] ?? productImage,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'product': product is Product ? product.toJson() : product,
      'addedAt': addedAt.toIso8601String(),
      'name': name,
      'price': price,
      'image': image,
      // For backward compatibility
      'id': id,
    };
  }
  
  // Helper methods for backward compatibility
  Product get productObject => product is Product ? product : Product.empty().copyWith(id: product.toString());
  String get productName => name ?? (product is Product ? product.name : '');
  double get productPrice => price ?? (product is Product ? product.price : 0);
  String get productImage => image ?? (product is Product && product.images.isNotEmpty ? product.images.first.url : '');
}

class Wishlist {
  final List<WishlistItem> items;

  Wishlist({required this.items});

  factory Wishlist.fromJson(Map<String, dynamic> json) {
    return Wishlist(
      items: json['items'] != null
          ? List<WishlistItem>.from(
              json['items'].map((x) => WishlistItem.fromJson(x)))
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'items': items.map((x) => x.toJson()).toList(),
    };
  }

  factory Wishlist.empty() {
    return Wishlist(items: []);
  }
}

class WishlistRequest {
  final String productId;

  WishlistRequest({required this.productId});

  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
    };
  }
}
