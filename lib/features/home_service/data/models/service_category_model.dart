import 'package:equatable/equatable.dart';

class ServiceCategoryModel extends Equatable {
  final int? id;
  final String? name;
  final String? image;

  const ServiceCategoryModel({this.id, this.name, this.image});

  factory ServiceCategoryModel.fromJson(Map<String, dynamic> json) {
    return ServiceCategoryModel(
      id: json['id'] as int?,
      name: json['name'] as String?,
      image: json['image'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'image': image,
      };

  @override
  List<Object?> get props => [id, name, image];
}
