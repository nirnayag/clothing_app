class CategoryImage {
  final String url;
  final String public_id;

  CategoryImage({
    required this.url,
    required this.public_id,
  });

  factory CategoryImage.fromJson(dynamic json) {
    if (json is String) {
      // Handle case where image is just a string URL
      return CategoryImage(url: json, public_id: '');
    } else if (json is Map<String, dynamic>) {
      return CategoryImage(
        url: json['url'] ?? '',
        public_id: json['public_id'] ?? '',
      );
    } else {
      // Default case for unexpected input
      return CategoryImage(url: '', public_id: '');
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'url': url,
      'public_id': public_id,
    };
  }
}

class Category {
  final String id;
  final String name;
  final String slug;
  final String description;
  final String? parent;
  final CategoryImage image;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  Category({
    required this.id,
    required this.name,
    this.slug = '',
    required this.description,
    this.parent,
    required this.image,
    this.isActive = true,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    // Handle image field which could be a string or an object
    CategoryImage categoryImage;
    if (json['image'] != null) {
      if (json['image'] is String) {
        categoryImage = CategoryImage(url: json['image'], public_id: '');
      } else {
        categoryImage = CategoryImage.fromJson(json['image']);
      }
    } else {
      categoryImage = CategoryImage(url: '', public_id: '');
    }

    return Category(
      id: json['_id'] ?? json['id'] ?? '',
      name: json['name'] ?? '',
      slug: json['slug'] ?? '',
      description: json['description'] ?? '',
      parent: json['parent'],
      image: categoryImage,
      isActive: json['isActive'] ?? true,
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
      'name': name,
      'slug': slug,
      'description': description,
      'parent': parent,
      'image': image.toJson(),
      'isActive': isActive,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      // For backward compatibility
      'id': id,
    };
  }
  
  // Helper method to get image URL as string for backward compatibility
  String get imageUrl => image.url;
  
  factory Category.empty() {
    return Category(
      id: '',
      name: '',
      description: '',
      image: CategoryImage(url: '', public_id: ''),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }
}
