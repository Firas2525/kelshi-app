class BaseCategoryModel {
  final int id;
  final String image;
  final String name;
  final bool isActive;
  final int type;

  BaseCategoryModel({
    required this.id,
    required this.image,
    required this.name,
    required this.isActive,
    required this.type,
  });

  factory BaseCategoryModel.fromJson(Map<String, dynamic> json) {
    return BaseCategoryModel(
      id: json['id'] ?? 0,
      image: json['image'] ?? "",
      name: json['name'] ?? "",
      isActive: json['is_active'] ?? false,
      type: json['type'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "image": image,
      "name": name,
      "is_active": isActive,
      "type": type,
    };
  }
}
