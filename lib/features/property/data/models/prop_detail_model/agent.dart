import 'package:equatable/equatable.dart';

import 'address.dart';
import 'city.dart';
import 'language_id.dart';
import 'member_business.dart';

class Agent extends Equatable {
  final int? id;
  final String? type;
  final String? name;
  final String? email;
  final String? phone;
  final City? city;
  final LanguageId? languageId;
  final String? birthdate;
  final String? gender;
  final dynamic category;
  final int? isActive;
  final DateTime? updatedAt;
  final DateTime? createdAt;
  final int? canNotify;
  final String? image;
  final String? lat;
  final String? lng;
  final List<Address>? address;
  final List<dynamic>? ownedBusinesses;
  final int? countPropertiesForRent;
  final int? countPropertiesForSale;
  final MemberBusiness? memberBusiness;

  const Agent({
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
    this.countPropertiesForRent,
    this.countPropertiesForSale,
    this.memberBusiness,
  });

  factory Agent.fromJson(Map<String, dynamic> json) => Agent(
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
        address: (json['address'] as List<dynamic>?)
            ?.map((e) => Address.fromJson(e as Map<String, dynamic>))
            .toList(),
        ownedBusinesses: json['owned_businesses'] as List<dynamic>?,
        countPropertiesForRent: json['count_properties_for_rent'] as int?,
        countPropertiesForSale: json['count_properties_for_sale'] as int?,
        memberBusiness: json['member_business'] == null
            ? null
            : MemberBusiness.fromJson(
                json['member_business'] as Map<String, dynamic>),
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
        'address': address?.map((e) => e.toJson()).toList(),
        'owned_businesses': ownedBusinesses,
        'count_properties_for_rent': countPropertiesForRent,
        'count_properties_for_sale': countPropertiesForSale,
        'member_business': memberBusiness?.toJson(),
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
      countPropertiesForRent,
      countPropertiesForSale,
      memberBusiness,
    ];
  }
}
