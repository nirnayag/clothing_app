import 'category_model.dart';

class ProductImage {
  final String url;
  final String public_id;
  final bool isDefault;
  final String altText;
  final int position;

  ProductImage({
    required this.url,
    required this.public_id,
    this.isDefault = false,
    this.altText = '',
    this.position = 0,
  });

  factory ProductImage.fromJson(Map<String, dynamic> json) {
    return ProductImage(
      url: json['url'] ?? '',
      public_id: json['public_id'] ?? '',
      isDefault: json['isDefault'] ?? false,
      altText: json['altText'] ?? '',
      position: json['position'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'url': url,
      'public_id': public_id,
      'isDefault': isDefault,
      'altText': altText,
      'position': position,
    };
  }
}

class Collection {
  final String id;
  final String name;

  Collection({
    required this.id,
    required this.name,
  });

  factory Collection.fromJson(Map<String, dynamic> json) {
    return Collection(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
    };
  }
}

class Specification {
  final String name;
  final String value;

  Specification({
    required this.name,
    required this.value,
  });

  factory Specification.fromJson(Map<String, dynamic> json) {
    return Specification(
      name: json['name'] ?? '',
      value: json['value'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'value': value,
    };
  }
}

class ProductVariantWeight {
  final double value;
  final String unit; // g, kg, oz, lb

  ProductVariantWeight({
    required this.value,
    required this.unit,
  });

  factory ProductVariantWeight.fromJson(Map<String, dynamic> json) {
    return ProductVariantWeight(
      value: (json['value'] ?? 0).toDouble(),
      unit: json['unit'] ?? 'g',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'value': value,
      'unit': unit,
    };
  }
}

class ProductVariantDimensions {
  final double length;
  final double width;
  final double height;
  final String unit; // cm, in

  ProductVariantDimensions({
    required this.length,
    required this.width,
    required this.height,
    required this.unit,
  });

  factory ProductVariantDimensions.fromJson(Map<String, dynamic> json) {
    return ProductVariantDimensions(
      length: (json['length'] ?? 0).toDouble(),
      width: (json['width'] ?? 0).toDouble(),
      height: (json['height'] ?? 0).toDouble(),
      unit: json['unit'] ?? 'cm',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'length': length,
      'width': width,
      'height': height,
      'unit': unit,
    };
  }
}

class ProductVariant {
  final String id;
  final String name;
  final String sku;
  final double price;
  final double compareAtPrice;
  final int quantity;
  final ProductVariantWeight? weight;
  final ProductVariantDimensions? dimensions;
  final ProductImage? image;
  final bool isDefault;

  ProductVariant({
    required this.id,
    required this.name,
    required this.sku,
    required this.price,
    this.compareAtPrice = 0,
    required this.quantity,
    this.weight,
    this.dimensions,
    this.image,
    this.isDefault = false,
  });

  factory ProductVariant.fromJson(Map<String, dynamic> json) {
    return ProductVariant(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      sku: json['sku'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      compareAtPrice: (json['compareAtPrice'] ?? 0).toDouble(),
      quantity: json['quantity'] ?? 0,
      weight: json['weight'] != null ? ProductVariantWeight.fromJson(json['weight']) : null,
      dimensions: json['dimensions'] != null ? ProductVariantDimensions.fromJson(json['dimensions']) : null,
      image: json['image'] != null ? ProductImage.fromJson(json['image']) : null,
      isDefault: json['isDefault'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'sku': sku,
      'price': price,
      'compareAtPrice': compareAtPrice,
      'quantity': quantity,
      'weight': weight?.toJson(),
      'dimensions': dimensions?.toJson(),
      'image': image?.toJson(),
      'isDefault': isDefault,
    };
  }
}

class Product {
  final String id;
  final String name;
  final String slug;
  final String description;
  final String shortDescription;
  final double price;
  final double compareAtPrice;
  final String taxStatus; // taxable, shipping_only, none
  final String taxClass;
  final bool trackQuantity;
  final int quantity;
  final bool allowOutOfStockPurchases;
  final bool hasFreeShipping;
  final bool hasVariants;
  final List<ProductImage> images;
  final Category category;
  final List<Collection> collections;
  final List<String> tags;
  final String status; // draft, active, archived
  final bool isFeatured;
  final bool isBestSeller;
  final bool isNewArrival;
  final bool isOnSale;
  final double ratings;
  final int numOfReviews;
  final List<Specification> specifications;
  final List<ProductVariant> variants;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String url;
  
  // Backward compatibility fields
  final int discount;
  final List<String> sizes;
  final List<String> colors;
  final String brand;
  final String material;
  final String gender;
  final double rating;
  final int reviewCount;

  Product({
    required this.id,
    required this.name,
    required this.slug,
    required this.description,
    this.shortDescription = '',
    required this.price,
    this.compareAtPrice = 0,
    this.taxStatus = 'taxable',
    this.taxClass = '',
    this.trackQuantity = true,
    required this.quantity,
    this.allowOutOfStockPurchases = false,
    this.hasFreeShipping = false,
    this.hasVariants = false,
    required this.images,
    required this.category,
    required this.collections,
    required this.tags,
    this.status = 'active',
    this.isFeatured = false,
    this.isBestSeller = false,
    this.isNewArrival = false,
    this.isOnSale = false,
    this.ratings = 0.0,
    this.numOfReviews = 0,
    required this.specifications,
    required this.variants,
    required this.createdAt,
    required this.updatedAt,
    this.url = '',
    // Backward compatibility fields
    this.discount = 0,
    List<String>? sizes,
    List<String>? colors,
    this.brand = '',
    this.material = '',
    this.gender = '',
    double? rating,
    int? reviewCount,
  }) : 
    this.sizes = sizes ?? [],
    this.colors = colors ?? [],
    this.rating = rating ?? ratings,
    this.reviewCount = reviewCount ?? numOfReviews;

  factory Product.fromJson(Map<String, dynamic> json) {
    // Parse images
    List<ProductImage> imagesList = [];
    if (json['images'] != null && json['images'] is List) {
      imagesList = List<ProductImage>.from(
        (json['images'] as List).map((x) => ProductImage.fromJson(x))
      );
    }

    // Parse collections
    List<Collection> collectionsList = [];
    if (json['collections'] != null && json['collections'] is List) {
      collectionsList = List<Collection>.from(
        (json['collections'] as List).map((x) => Collection.fromJson(x))
      );
    }

    // Parse tags
    List<String> tagsList = [];
    if (json['tags'] != null && json['tags'] is List) {
      tagsList = List<String>.from(json['tags']);
    }

    // Parse specifications
    List<Specification> specsList = [];
    if (json['specifications'] != null && json['specifications'] is List) {
      specsList = List<Specification>.from(
        (json['specifications'] as List).map((x) => Specification.fromJson(x))
      );
    }

    // Parse variants
    List<ProductVariant> variantsList = [];
    if (json['variants'] != null && json['variants'] is List) {
      variantsList = List<ProductVariant>.from(
        (json['variants'] as List).map((x) => ProductVariant.fromJson(x))
      );
    }

    // Extract sizes and colors from variants if available
    List<String> extractedSizes = [];
    List<String> extractedColors = [];
    
    if (variantsList.isNotEmpty) {
      // Try to extract sizes and colors from variant names
      for (var variant in variantsList) {
        final parts = variant.name.split(' / ');
        if (parts.length > 1) {
          // Assuming format is 'Size / Color'
          if (!extractedSizes.contains(parts[0]) && parts[0].isNotEmpty) {
            extractedSizes.add(parts[0]);
          }
          if (parts.length > 1 && !extractedColors.contains(parts[1]) && parts[1].isNotEmpty) {
            extractedColors.add(parts[1]);
          }
        }
      }
    }
    
    // Handle legacy fields
    List<String> sizesFromJson = [];
    if (json['sizes'] != null && json['sizes'] is List) {
      sizesFromJson = List<String>.from(json['sizes']);
    }
    
    List<String> colorsFromJson = [];
    if (json['colors'] != null && json['colors'] is List) {
      colorsFromJson = List<String>.from(json['colors']);
    }
    
    // Calculate discount percentage if compareAtPrice is available
    int discountPercentage = 0;
    final price = (json['price'] ?? 0).toDouble();
    final compareAtPrice = (json['compareAtPrice'] ?? 0).toDouble();
    
    if (compareAtPrice > 0 && compareAtPrice > price) {
      discountPercentage = ((compareAtPrice - price) / compareAtPrice * 100).round();
    } else if (json['discount'] != null) {
      // Use provided discount if available
      discountPercentage = json['discount'];
    }
    
    return Product(
      id: json['_id'] ?? json['id'] ?? '',
      name: json['name'] ?? '',
      slug: json['slug'] ?? '',
      description: json['description'] ?? '',
      shortDescription: json['shortDescription'] ?? '',
      price: price,
      compareAtPrice: compareAtPrice,
      taxStatus: json['taxStatus'] ?? 'taxable',
      taxClass: json['taxClass'] ?? '',
      trackQuantity: json['trackQuantity'] ?? true,
      quantity: json['quantity'] ?? json['stock'] ?? 0,
      allowOutOfStockPurchases: json['allowOutOfStockPurchases'] ?? false,
      hasFreeShipping: json['hasFreeShipping'] ?? false,
      hasVariants: json['hasVariants'] ?? false,
      images: imagesList,
      category: json['category'] != null
          ? Category.fromJson(json['category'])
          : Category(
              id: '',
              name: '',
              description: '',
              image: CategoryImage(url: '', public_id: ''),
              createdAt: DateTime.now(),
              updatedAt: DateTime.now(),
            ),
      collections: collectionsList,
      tags: tagsList,
      status: json['status'] ?? 'active',
      isFeatured: json['isFeatured'] ?? false,
      isBestSeller: json['isBestSeller'] ?? false,
      isNewArrival: json['isNewArrival'] ?? false,
      isOnSale: json['isOnSale'] ?? false,
      ratings: (json['ratings'] ?? 0).toDouble(),
      numOfReviews: json['numOfReviews'] ?? 0,
      specifications: specsList,
      variants: variantsList,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : DateTime.now(),
      url: json['url'] ?? '',
      // Backward compatibility fields
      discount: discountPercentage,
      // Add default sizes and colors if none are provided
      sizes: sizesFromJson.isNotEmpty ? sizesFromJson : (extractedSizes.isNotEmpty ? extractedSizes : ['S', 'M', 'L', 'XL']),
      colors: colorsFromJson.isNotEmpty ? colorsFromJson : (extractedColors.isNotEmpty ? extractedColors : ['Black', 'White', 'Blue', 'Red']),
      brand: json['brand'] ?? '',
      material: json['material'] ?? '',
      gender: json['gender'] ?? '',
      rating: (json['rating'] ?? json['ratings'] ?? 0).toDouble(),
      reviewCount: json['reviewCount'] ?? json['numOfReviews'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'slug': slug,
      'description': description,
      'shortDescription': shortDescription,
      'price': price,
      'compareAtPrice': compareAtPrice,
      'taxStatus': taxStatus,
      'taxClass': taxClass,
      'trackQuantity': trackQuantity,
      'quantity': quantity,
      'allowOutOfStockPurchases': allowOutOfStockPurchases,
      'hasFreeShipping': hasFreeShipping,
      'hasVariants': hasVariants,
      'images': images.map((image) => image.toJson()).toList(),
      'category': category.toJson(),
      'collections': collections.map((collection) => collection.toJson()).toList(),
      'tags': tags,
      'status': status,
      'isFeatured': isFeatured,
      'isBestSeller': isBestSeller,
      'isNewArrival': isNewArrival,
      'isOnSale': isOnSale,
      'ratings': ratings,
      'numOfReviews': numOfReviews,
      'specifications': specifications.map((spec) => spec.toJson()).toList(),
      'variants': variants.map((variant) => variant.toJson()).toList(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'url': url,
      // Backward compatibility fields
      'id': id,
      'discount': discount,
      'sizes': sizes,
      'colors': colors,
      'brand': brand,
      'material': material,
      'gender': gender,
      'rating': rating,
      'reviewCount': reviewCount,
      'stock': quantity,
      // Convert images to string URLs for backward compatibility
      'imageUrls': imageUrls,
    };
  }

  double get discountedPrice {
    if (compareAtPrice > 0 && compareAtPrice > price) {
      return price;
    }
    return price;
  }

  String get formattedPrice {
    return '₹${price.toStringAsFixed(2)}';
  }
  
  // Helper method to get image URLs as strings for backward compatibility
  List<String> get imageUrls {
    return images.map((img) => img.url).toList();
  }
  
  // Helper method to get the first image URL
  String get imageUrl {
    return images.isNotEmpty ? images.first.url : '';
  }
  
  // Helper method to convert a ProductImage to a string
  String imageToString(ProductImage? image) {
    return image?.url ?? '';
  }

  Product copyWith({
    String? id,
    String? name,
    String? slug,
    String? description,
    String? shortDescription,
    double? price,
    double? compareAtPrice,
    String? taxStatus,
    String? taxClass,
    bool? trackQuantity,
    int? quantity,
    bool? allowOutOfStockPurchases,
    bool? hasFreeShipping,
    bool? hasVariants,
    List<ProductImage>? images,
    Category? category,
    List<Collection>? collections,
    List<String>? tags,
    String? status,
    bool? isFeatured,
    bool? isBestSeller,
    bool? isNewArrival,
    bool? isOnSale,
    double? ratings,
    int? numOfReviews,
    List<Specification>? specifications,
    List<ProductVariant>? variants,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? url,
    // Backward compatibility fields
    int? discount,
    List<String>? sizes,
    List<String>? colors,
    String? brand,
    String? material,
    String? gender,
    double? rating,
    int? reviewCount,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      slug: slug ?? this.slug,
      description: description ?? this.description,
      shortDescription: shortDescription ?? this.shortDescription,
      price: price ?? this.price,
      compareAtPrice: compareAtPrice ?? this.compareAtPrice,
      taxStatus: taxStatus ?? this.taxStatus,
      taxClass: taxClass ?? this.taxClass,
      trackQuantity: trackQuantity ?? this.trackQuantity,
      quantity: quantity ?? this.quantity,
      allowOutOfStockPurchases: allowOutOfStockPurchases ?? this.allowOutOfStockPurchases,
      hasFreeShipping: hasFreeShipping ?? this.hasFreeShipping,
      hasVariants: hasVariants ?? this.hasVariants,
      images: images ?? this.images,
      category: category ?? this.category,
      collections: collections ?? this.collections,
      tags: tags ?? this.tags,
      status: status ?? this.status,
      isFeatured: isFeatured ?? this.isFeatured,
      isBestSeller: isBestSeller ?? this.isBestSeller,
      isNewArrival: isNewArrival ?? this.isNewArrival,
      isOnSale: isOnSale ?? this.isOnSale,
      ratings: ratings ?? this.ratings,
      numOfReviews: numOfReviews ?? this.numOfReviews,
      specifications: specifications ?? this.specifications,
      variants: variants ?? this.variants,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      url: url ?? this.url,
      // Backward compatibility fields
      discount: discount ?? this.discount,
      sizes: sizes ?? this.sizes,
      colors: colors ?? this.colors,
      brand: brand ?? this.brand,
      material: material ?? this.material,
      gender: gender ?? this.gender,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
    );
  }
  
  factory Product.empty() {
    return Product(
      id: '',
      name: '',
      slug: '',
      description: '',
      shortDescription: '',
      price: 0,
      compareAtPrice: 0,
      taxStatus: 'taxable',
      taxClass: '',
      trackQuantity: true,
      quantity: 0,
      allowOutOfStockPurchases: false,
      hasFreeShipping: false,
      hasVariants: false,
      images: [],
      category: Category(
        id: '',
        name: '',
        description: '',
        image: CategoryImage(url: '', public_id: ''),
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
      collections: [],
      tags: [],
      status: 'active',
      isFeatured: false,
      isBestSeller: false,
      isNewArrival: false,
      isOnSale: false,
      ratings: 0,
      numOfReviews: 0,
      specifications: [],
      variants: [],
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      url: '',
      // Backward compatibility fields
      discount: 0,
      sizes: ['S', 'M', 'L', 'XL'],
      colors: ['Black', 'White', 'Blue', 'Red'],
      brand: '',
      material: '',
      gender: '',
      rating: 0,
      reviewCount: 0,
    );
  }
}

class ProductsResponse {
  final bool success;
  final int count;
  final int total;
  final int page;
  final int pages;
  final List<Product> data;

  ProductsResponse({
    required this.success,
    required this.count,
    required this.total,
    required this.page,
    required this.pages,
    required this.data,
  });

  factory ProductsResponse.fromJson(dynamic json) {
    // Handle different response formats
    if (json is! Map<String, dynamic>) {
      return ProductsResponse(
        success: false,
        count: 0,
        total: 0,
        page: 1,
        pages: 1,
        data: [],
      );
    }
    
    final Map<String, dynamic> data = json;
    List<Product> productsList = [];
    bool isSuccess = data['success'] ?? false;
    int count = 0;
    int total = 0;
    int currentPage = 1;
    int totalPages = 1;
    
    // Check for different response structures
    if (data.containsKey('data') && data['data'] is List) {
      // Format: {success: true, count: 10, data: [{...}, {...}]}
      try {
        productsList = List<Product>.from(
          (data['data'] as List).map((x) => Product.fromJson(x))
        );
        count = productsList.length;
        total = data['total'] ?? count;
        currentPage = data['page'] ?? 1;
        totalPages = data['pages'] ?? 1;
      } catch (e) {
        // Error handling silently
      }
    } else if (data.containsKey('products') && data['products'] is List) {
      // Standard format: {products: [{...}, {...}], totalProducts: 10, ...}
      try {
        productsList = List<Product>.from(
          (data['products'] as List).map((x) => Product.fromJson(x))
        );
        count = productsList.length;
        total = data['totalProducts'] ?? count;
        currentPage = data['page'] ?? 1;
        totalPages = data['totalPages'] ?? 1;
      } catch (e) {
        // Error handling silently
      }
    } else if (data.containsKey('items') && data['items'] is List) {
      // Alternative format: {items: [{...}, {...}], total: 10, ...}
      try {
        productsList = List<Product>.from(
          (data['items'] as List).map((x) => Product.fromJson(x))
        );
        count = productsList.length;
        total = data['total'] ?? count;
        currentPage = data['currentPage'] ?? 1;
        totalPages = data['totalPages'] ?? 1;
      } catch (e) {
        // Error handling silently
      }
    }
    
    return ProductsResponse(
      success: isSuccess,
      count: count,
      total: total,
      page: currentPage,
      pages: totalPages,
      data: productsList,
    );
  }
  
  // For backward compatibility
  List<Product> get products => data;
  int get totalProducts => total;
  int get limit => count;
  int get totalPages => pages;
}
