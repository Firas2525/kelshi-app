import 'package:equatable/equatable.dart';

import 'city.dart';
import 'language_id.dart';

class ProfileModel extends Equatable {
  final int? id;
  final String? type;
  final String? name;
  final String? email;
  final String? phone;
  final City? city;
  final LanguageId? languageId;
  final dynamic birthdate;
  final dynamic gender;
  final dynamic category;
  final int? isActive;
  final DateTime? updatedAt;
  final DateTime? createdAt;
  final int? canNotify;
  final String? image;
  final String? lat;
  final String? lng;
  final List<dynamic>? address;
  final List<dynamic>? ownedBusinesses;
  final dynamic memberBusiness;

  const ProfileModel({
    this.id,
    this.type,
    this.name,
    this.email,
    this.phone,
    this.city,
    this.languageId,
    this.birthdate,
    this.gender,
    this.category,
    this.isActive,
    this.updatedAt,
    this.createdAt,
    this.canNotify,
    this.image,
    this.lat,
    this.lng,
    this.address,
    this.ownedBusinesses,
    this.memberBusiness,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) => ProfileModel(
        id: json['id'] as int?,
        type: json['type'] as String?,
        name: json['name'] as String?,
        email: json['email'] as String?,
        phone: json['phone'] as String?,
        city: json['city'] == null
            ? null
            : City.fromJson(json['city'] as Map<String, dynamic>),
        languageId: json['language_id'] == null
            ? null
            : LanguageId.fromJson(json['language_id'] as Map<String, dynamic>),
        birthdate: json['birthdate'] as dynamic,
        gender: json['gender'] as dynamic,
        category: json['category'] as dynamic,
        isActive: json['is_active'] as int?,
        updatedAt: json['updated_at'] == null
            ? null
            : DateTime.parse(json['updated_at'] as String),
        createdAt: json['created_at'] == null
            ? null
            : DateTime.parse(json['created_at'] as String),
        canNotify: json['can_notify'] as int?,
        image: json['image'] as String?,
        lat: json['lat'] as String?,
        lng: json['lng'] as String?,
        address: json['address'] as List<dynamic>?,
        ownedBusinesses: json['owned_businesses'] as List<dynamic>?,
        memberBusiness: json['member_business'] as dynamic,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type,
        'name': name,
        'email': email,
        'phone': phone,
        'city': city?.toJson(),
        'language_id': languageId?.toJson(),
        'birthdate': birthdate,
        'gender': gender,
        'category': category,
        'is_active': isActive,
        'updated_at': updatedAt?.toIso8601String(),
        'created_at': createdAt?.toIso8601String(),
        'can_notify': canNotify,
        'image': image,
        'lat': lat,
        'lng': lng,
        'address': address,
        'owned_businesses': ownedBusinesses,
        'member_business': memberBusiness,
      };

  @override
  List<Object?> get props {
    return [
      id,
      type,
      name,
      email,
      phone,
      city,
      languageId,
      birthdate,
      gender,
      category,
      isActive,
      updatedAt,
      createdAt,
      canNotify,
      image,
      lat,
      lng,
      address,
      ownedBusinesses,
      memberBusiness,
    ];
  }
}
