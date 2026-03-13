import 'package:equatable/equatable.dart';

import 'about.dart';
import 'address.dart';
import 'category.dart';
import 'city.dart';
import 'contact_info.dart';
import 'language_id.dart';
import 'work.dart';

class Provider extends Equatable {
  final int? id;
  final String? type;
  final String? name;
  final String? email;
  final String? phone;
  final City? city;
  final LanguageId? languageId;
  final String? birthdate;
  final String? gender;
  final Category? category;
  final int? isActive;
  final DateTime? updatedAt;
  final DateTime? createdAt;
  final int? canNotify;
  final String? image;
  final String? lat;
  final String? lng;
  final List<Address>? address;
  final String? coverImage;
  final String? identifier;
  final List<Work>? work;
  final List<About>? about;
  final List<ContactInfo>? contactInfo;
  final bool? isServiceProvider;

  const Provider({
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
    this.coverImage,
    this.identifier,
    this.work,
    this.about,
    this.contactInfo,
    this.isServiceProvider,
  });

  factory Provider.fromJson(Map<String, dynamic> json) => Provider(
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
        birthdate: json['birthdate'] as String?,
        gender: json['gender'] as String?,
        category: json['category'] == null
            ? null
            : Category.fromJson(json['category'] as Map<String, dynamic>),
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
        address: (json['address'] as List<dynamic>?)
            ?.map((e) => Address.fromJson(e as Map<String, dynamic>))
            .toList(),
        coverImage: json['cover_image'] as String?,
        identifier: json['identifier'] as String?,
        work: (json['work'] as List<dynamic>?)
            ?.map((e) => Work.fromJson(e as Map<String, dynamic>))
            .toList(),
        about: (json['about'] as List<dynamic>?)
            ?.map((e) => About.fromJson(e as Map<String, dynamic>))
            .toList(),
        contactInfo: (json['contact_info'] as List<dynamic>?)
            ?.map((e) => ContactInfo.fromJson(e as Map<String, dynamic>))
            .toList(),
        isServiceProvider: json['is_service_provider'] as bool?,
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
        'category': category?.toJson(),
        'is_active': isActive,
        'updated_at': updatedAt?.toIso8601String(),
        'created_at': createdAt?.toIso8601String(),
        'can_notify': canNotify,
        'image': image,
        'lat': lat,
        'lng': lng,
        'address': address?.map((e) => e.toJson()).toList(),
        'cover_image': coverImage,
        'identifier': identifier,
        'work': work?.map((e) => e.toJson()).toList(),
        'about': about?.map((e) => e.toJson()).toList(),
        'contact_info': contactInfo?.map((e) => e.toJson()).toList(),
        'is_service_provider': isServiceProvider,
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
      coverImage,
      identifier,
      work,
      about,
      contactInfo,
      isServiceProvider,
    ];
  }
}
