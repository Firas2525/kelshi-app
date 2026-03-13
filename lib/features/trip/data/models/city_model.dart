import 'package:equatable/equatable.dart';

class City extends Equatable {
  final int id;
  final String? image;
  final String name;
  final bool isActive;

  const City({
    required this.id,
    required this.image,
    required this.name,
    required this.isActive,
  });

  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      id: json['id'] ?? 0,
      image: json['image'],
      name: json['name'] ?? '',
      isActive: json['is_active'] ?? false,
    );
  }

  @override
  List<Object?> get props => [id, image, name, isActive];
}
