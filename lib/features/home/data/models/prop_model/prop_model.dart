import 'package:equatable/equatable.dart';
import '../../../../property/data/models/prop_detail_model/company.dart';
import 'category.dart';
import 'city.dart';
import 'provider.dart';
import 'sub_category.dart';

class PropModel extends Equatable {
  final int? id;
  final String? name;
  final String? description;
  final String? additionalInformation;
  final Category? category;
  final SubCategory? subCategory;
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
  final DateTime? createdAt;
  final int? rating;
  final Provider? provider;
  final Company? company;

  const PropModel(
      {this.id,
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
      this.rating,
      this.provider,
      this.company});

  factory PropModel.fromJson(Map<String, dynamic> json) => PropModel(
        id: json['id'] as int?,
        name: json['name'] as String?,
        description: json['description'] as String?,
        additionalInformation: json['additional_information'] as String?,
        category: json['category'] == null
            ? null
            : Category.fromJson(json['category'] as Map<String, dynamic>),
        subCategory: json['sub_category'] == null
            ? null
            : SubCategory.fromJson(
                json['sub_category'] as Map<String, dynamic>),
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
        images: json['images'] != null ? (json['images'] as List).map((e) =>
            //'${AppApi.baseUrl}/$e'
            e.toString()).toList() : null,
        videos: json['videos'] != null ? (json['videos'] as List).map((e) =>
            //'${AppApi.baseUrl}/$e'
            e.toString()).toList() : null,
        location: json['location'] as String?,
        lat: json['lat'] as String?,
        lng: json['lng'] as String?,
        offeringType: json['offering_type'] as String?,
        furnishingStatus: json['furnishing_status'] as String?,
        condition: json['condition'] as String?,
        createdAt: json['created_at'] == null
            ? null
            : DateTime.parse(json['created_at']),
        rating: json['rating'] as int?,
        provider: json['provider'] == null
            ? null
            : Provider.fromJson(json['provider'] as Map<String, dynamic>),
        company: json['company'] == null
            ? null
            : Company.fromJson(json['company'] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'description': description,
        'additional_information': additionalInformation,
        'category': category?.toJson(),
        'sub_category': subCategory?.toJson(),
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
        'rating': rating,
        'provider': provider?.toJson(),
        'company': company?.toJson(),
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
      rating,
      provider,
      company
    ];
  }
}
