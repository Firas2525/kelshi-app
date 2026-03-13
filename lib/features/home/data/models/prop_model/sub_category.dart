import 'package:equatable/equatable.dart';

class SubCategory extends Equatable {
  final int? id;
  final dynamic image;
  final String? name;
  final bool? isActive;

  const SubCategory({this.id, this.image, this.name, this.isActive});

  factory SubCategory.fromJson(Map<String, dynamic> json) => SubCategory(
        id: json['id'] as int?,
        image: json['image'] as dynamic,
        name: json['name'] as String?,
        isActive: json['is_active'] as bool?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'image': image,
        'name': name,
        'is_active': isActive,
      };

  @override
  List<Object?> get props => [id, image, name, isActive];
}
