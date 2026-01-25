class CategoryModel {
  final String? id;
  final String? name;
  final String? imageUrl;
  final String? description;
  final bool? isActive;

  CategoryModel({
    this.id,
    this.name,
    this.imageUrl,
    this.description,
    this.isActive,
  });

  // --- IMPLEMENTATION OF toJson ---
  /// Converts this CategoryModel instance into a map.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'imageUrl': imageUrl,
      'description': description,
      'isActive': isActive,
    };
  }

  // --- RECOMMENDED: fromJson FACTORY CONSTRUCTOR ---
  /// Creates a CategoryModel instance from a map.
  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      name: json['name'],
      imageUrl: json['imageUrl'],
      description: json['description'],
      isActive: json['isActive'],
    );
  }
}
