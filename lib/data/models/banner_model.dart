class Banner {
  final String id;
  final String title;
  final String description;
  final String image;
  final String link;
  final bool isActive;
  final int position;
  final int views;
  final int clicks;
  final DateTime createdAt;
  final DateTime updatedAt;

  Banner({
    required this.id,
    required this.title,
    required this.description,
    required this.image,
    required this.link,
    required this.isActive,
    required this.position,
    required this.views,
    required this.clicks,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Banner.fromJson(Map<String, dynamic> json) {
    return Banner(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      image: json['image'] ?? '',
      link: json['link'] ?? '',
      isActive: json['isActive'] ?? false,
      position: json['position'] ?? 0,
      views: json['views'] ?? 0,
      clicks: json['clicks'] ?? 0,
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
      'id': id,
      'title': title,
      'description': description,
      'image': image,
      'link': link,
      'isActive': isActive,
      'position': position,
      'views': views,
      'clicks': clicks,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
  
  factory Banner.empty() {
    return Banner(
      id: '',
      title: '',
      description: '',
      image: '',
      link: '',
      isActive: false,
      position: 0,
      views: 0,
      clicks: 0,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }
}
