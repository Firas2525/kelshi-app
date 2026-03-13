import 'package:equatable/equatable.dart';

import 'agent.dart';
import 'category.dart';
import 'city.dart';
import 'company.dart';

class Property extends Equatable {
  final int? id;
  final String? name;
  final String? description;
  final dynamic additionalInformation;
  final Category? category;
  final dynamic subCategory;
  final City? city;
  final bool? isActive;

  final String? price;
  final String? priceType;
  final String? minPrice;
  final String? maxPrice;

  final String? area;
  final int? bathroomsCount;
  final int? bedroomsCount;
  final String? types;
  final List<String>? images;
  final List<String>? videos;
  final String? location;
  final String? lat;
  final String? lng;
  final String? offeringType;
  final String? furnishingStatus;
  final String? condition;
  final String? createdAt;
  final dynamic avgRate;
  final List<String>? amenities;
  final Agent? agent;
  final Company? company;
  final List<dynamic>? reviews;

  const Property({
    this.id,
    this.name,
    this.description,
    this.additionalInformation,
    this.category,
    this.subCategory,
    this.city,
    this.isActive,
    this.price,
    this.priceType,
    this.minPrice,
    this.maxPrice,
    this.area,
    this.bathroomsCount,
    this.bedroomsCount,
    this.types,
    this.images,
    this.videos,
    this.location,
    this.lat,
    this.lng,
    this.offeringType,
    this.furnishingStatus,
    this.condition,
    this.createdAt,
    this.avgRate,
    this.amenities,
    this.agent,
    this.company,
    this.reviews,
  });

  factory Property.fromJson(Map<String, dynamic> json) => Property(
        id: json['id'] as int?,
        name: json['name'] as String?,
        description: json['description'] as String?,
        additionalInformation: json['additional_information'] as dynamic,
        category: json['category'] == null
            ? null
            : Category.fromJson(json['category'] as Map<String, dynamic>),
        subCategory: json['sub_category'] as dynamic,
        city: json['city'] == null
            ? null
            : City.fromJson(json['city'] as Map<String, dynamic>),
        isActive: json['is_active'] as bool?,
        price: json['price'] as String?,
        priceType: json['price_type'] as String?,
        maxPrice: json['max_price'] as String?,
        minPrice: json['min_price'] as String?,
        area: json['area'] as String?,
        bathroomsCount: json['bathrooms_count'] as int?,
        bedroomsCount: json['bedrooms_count'] as int?,
        types: json['types'] as String?,
        images: json['images'] == null
            ? null
            : (json['images'] as List).map((e) => e.toString()).toList(),
        videos: json['videos'] == null
            ? null
            : (json['videos'] as List).map((e) => e.toString()).toList(),
        location: json['location'] as String?,
        lat: json['lat'] as String?,
        lng: json['lng'] as String?,
        offeringType: json['offering_type'] as String?,
        furnishingStatus: json['furnishing_status'] as String?,
        condition: json['condition'] as String?,
        createdAt: json['created_at'] as String?,
        avgRate: json['avg_rate'] as dynamic,
        amenities: json['amenities'] == null
            ? null
            : (json['amenities'] as List).map((e) => e.toString()).toList(),
        agent: json['agent'] == null
            ? null
            : Agent.fromJson(json['agent'] as Map<String, dynamic>),
        company: json['company'] == null
            ? null
            : Company.fromJson(json['company'] as Map<String, dynamic>),
        reviews: json['reviews'] as List<dynamic>?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'description': description,
        'additional_information': additionalInformation,
        'category': category?.toJson(),
        'sub_category': subCategory,
        'city': city?.toJson(),
        'is_active': isActive,
        'price': price,
        'price_type': priceType,
        'max_price': maxPrice,
        'min_price': minPrice,
        'area': area,
        'bathrooms_count': bathroomsCount,
        'bedrooms_count': bedroomsCount,
        'types': types,
        'images': images,
        'videos': videos,
        'location': location,
        'lat': lat,
        'lng': lng,
        'offering_type': offeringType,
        'furnishing_status': furnishingStatus,
        'condition': condition,
        'created_at': createdAt,
        'avg_rate': avgRate,
        'amenities': amenities,
        'agent': agent?.toJson(),
        'company': company?.toJson(),
        'reviews': reviews,
      };

  @override
  List<Object?> get props {
    return [
      id,
      name,
      description,
      additionalInformation,
      category,
      subCategory,
      city,
      isActive,
      price,
      priceType,
      maxPrice,
      minPrice,
      area,
      bathroomsCount,
      bedroomsCount,
      types,
      images,
      videos,
      location,
      lat,
      lng,
      offeringType,
      furnishingStatus,
      condition,
      createdAt,
      avgRate,
      amenities,
      agent,
      company,
      reviews,
    ];
  }
}
