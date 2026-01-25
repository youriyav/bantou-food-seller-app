class BrandModel {
  final String? id;
  final String? imageUrl;
  final String? name;
  final String? description;

  BrandModel({
    this.id,
    this.imageUrl,
    this.name,
    this.description,
  });

  // --- IMPLEMENTATION OF toJson ---
  /// Converts this BrandModel instance into a map.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'imageUrl': imageUrl,
      'name': name,
      'description': description,
    };
  }

  // --- RECOMMENDED: fromJson FACTORY CONSTRUCTOR ---
  /// Creates a BrandModel instance from a map.
  factory BrandModel.fromJson(Map<String, dynamic> json) {
    return BrandModel(
      id: json['id'],
      name: json['name'],
      imageUrl: json['image']['url'],
      description: json['description'],
    );
  }
}
