import 'package:equatable/equatable.dart';

class Related extends Equatable {
  final int? id;
  final int? providerId;
  final int? categoryId;
  final dynamic subCategoryId;
  final int? placeId;
  final int? businessId;
  final String? lat;
  final String? lng;
  final int? bathroomsCount;
  final int? bedroomsCount;
  final String? price;
  final String? area;
  final bool? isActive;
  final dynamic rating;
  final String? offeringType;
  final String? furnishingStatus;
  final String? condition;
  final List<String>? images;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? propertyType;
  final dynamic agentId;
  final List<String>? amenities;
  final String? name;

  const Related({
    this.id,
    this.providerId,
    this.categoryId,
    this.subCategoryId,
    this.placeId,
    this.businessId,
    this.lat,
    this.lng,
    this.bathroomsCount,
    this.bedroomsCount,
    this.price,
    this.area,
    this.isActive,
    this.rating,
    this.offeringType,
    this.furnishingStatus,
    this.condition,
    this.images,
    this.createdAt,
    this.updatedAt,
    this.propertyType,
    this.agentId,
    this.amenities,
    this.name,
  });

  factory Related.fromJson(Map<String, dynamic> json) => Related(
        id: json['id'] as int?,
        providerId: json['provider_id'] as int?,
        categoryId: json['category_id'] as int?,
        subCategoryId: json['sub_category_id'] as dynamic,
        placeId: json['place_id'] as int?,
        businessId: json['business_id'] as int?,
        lat: json['lat'] as String?,
        lng: json['lng'] as String?,
        bathroomsCount: json['bathrooms_count'] as int?,
        bedroomsCount: json['bedrooms_count'] as int?,
        price: json['price'] as String?,
        area: json['area'] as String?,
        isActive: json['is_active'] as bool?,
        rating: json['rating'] as dynamic,
        offeringType: json['offering_type'] as String?,
        furnishingStatus: json['furnishing_status'] as String?,
        condition: json['condition'] as String?,
        images: json['images'] != null ? (json['images'] as List).map((e) =>
            //'${AppApi.baseUrl}/$e'
            e.toString()).toList() : null,
        createdAt: json['created_at'] == null
            ? null
            : DateTime.parse(json['created_at'] as String),
        updatedAt: json['updated_at'] == null
            ? null
            : DateTime.parse(json['updated_at'] as String),
        propertyType: json['property_type'] as String?,
        agentId: json['agent_id'] as dynamic,
        amenities: json['amenities'] == null
            ? null
            : (json['amenities'] as List).map((e) => e.toString()).toList(),
        name: json['name'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'provider_id': providerId,
        'category_id': categoryId,
        'sub_category_id': subCategoryId,
        'place_id': placeId,
        'business_id': businessId,
        'lat': lat,
        'lng': lng,
        'bathrooms_count': bathroomsCount,
        'bedrooms_count': bedroomsCount,
        'price': price,
        'area': area,
        'is_active': isActive,
        'rating': rating,
        'offering_type': offeringType,
        'furnishing_status': furnishingStatus,
        'condition': condition,
        'created_at': createdAt?.toIso8601String(),
        'updated_at': updatedAt?.toIso8601String(),
        'property_type': propertyType,
        'agent_id': agentId,
        'amenities': amenities,
        'name': name,
      };

  @override
  List<Object?> get props {
    return [
      id,
      providerId,
      categoryId,
      subCategoryId,
      placeId,
      businessId,
      lat,
      lng,
      bathroomsCount,
      bedroomsCount,
      price,
      area,
      isActive,
      rating,
      offeringType,
      furnishingStatus,
      condition,
      createdAt,
      updatedAt,
      propertyType,
      agentId,
      amenities,
      name,
    ];
  }
}
