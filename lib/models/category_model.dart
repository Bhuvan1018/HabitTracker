class CategoryModel {
  final String id;
  final String name;
  final String? iconName;
  final String? color;
  final DateTime createdAt;

  CategoryModel({
    required this.id,
    required this.name,
    this.iconName,
    this.color,
    required this.createdAt,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] as String,
      name: json['name'] as String,
      iconName: json['icon_name'] as String?,
      color: json['color'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'icon_name': iconName,
      'color': color,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
