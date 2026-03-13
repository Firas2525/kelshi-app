import 'clinic_model.dart';
import 'package:equatable/equatable.dart';

class UserModel extends Equatable {
  final int id;
  final String type;
  final String name;
  final String email;
  final String phone;
  final City city;
  final String? image;

  const UserModel({
    required this.id,
    required this.type,
    required this.name,
    required this.email,
    required this.phone,
    required this.city,
    required this.image,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? 0,
      type: json['type'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      city: City.fromJson(json['city'] ?? {}),
      image: json['image'],
    );
  }

  @override
  List<Object?> get props => [id, type, name, email, phone, city, image];
}