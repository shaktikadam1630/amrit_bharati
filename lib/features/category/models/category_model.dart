class Category {
  final int id;
  final int parentId;
  final String name;
  final bool isActive;
  final int position;
  final int level;
  final int productCount;
  final List<Category> children;

  Category({
    required this.id,
    required this.parentId,
    required this.name,
    required this.isActive,
    required this.position,
    required this.level,
    required this.productCount,
    required this.children,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'] as int,
      parentId: json['parent_id'] as int,
      name: (json['name'] ?? '') as String,
      isActive: (json['is_active'] ?? false) as bool,
      position: (json['position'] ?? 0) as int,
      level: (json['level'] ?? 0) as int,
      productCount: (json['product_count'] ?? 0) as int,
      children:
          (json['children_data'] as List<dynamic>?)
              ?.map((e) => Category.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}
