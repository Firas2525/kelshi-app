import 'package:equatable/equatable.dart';

class Category extends Equatable {
  final int? id;
  final String? image;
  final String? name;
  final bool? isActive;
  final int? type;

  const Category({
    this.id,
    this.image,
    this.name,
    this.isActive,
    this.type,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
        id: json['id'] as int?,
        image: json['image'] as String?,
        name: json['name'] as String?,
        isActive: json['is_active'] as bool?,
        type: json['type'] as int?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'image': image,
        'name': name,
        'is_active': isActive,
        'type': type,
      };

  @override
  List<Object?> get props => [id, image, name, isActive, type];
}
