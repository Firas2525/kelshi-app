import 'package:equatable/equatable.dart';

class CityModel extends Equatable {
  final int? id;
  final String? image;
  final String? name;
  final bool? isActive;

  const CityModel({this.id, this.image, this.name, this.isActive});

  factory CityModel.fromJson(Map<String, dynamic> json) => CityModel(
        id: json['id'] as int?,
        image: json['image'] as String?,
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
