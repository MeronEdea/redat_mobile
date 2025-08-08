class Category {
  final String id;
  final String name;
  final String description;
  final String? imageUrl;
  final int employeeCount;

  Category({
    required this.id,
    required this.name,
    required this.description,
    this.imageUrl,
    this.employeeCount = 0,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id']?.toString() ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['image_url'],
      employeeCount: json['employee_count'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'image_url': imageUrl,
      'employee_count': employeeCount,
    };
  }
} 