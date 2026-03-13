import 'package:equatable/equatable.dart';
import 'package:super_app/features/cars/data/models/car_make_model.dart';
import '../../../../salon/data/models/service_model/business.dart';
import 'image.dart';

class CarModel extends Equatable {
  final int? id;
  final int? saveID;
  final String? description;
  final BusinessModel? business;
  final String? year;
  final String? priceType;
  final String? price;
  final dynamic minPrice;
  final dynamic rangePrice;
  final String? mileage;
  final String? bodyType;
  final String? fuelType;
  final String? transmission;
  final String? color;
  final String? condition;
  final String? availabilityFrom;
  final String? availabilityTo;
  final String? status;
  final String? createdAt;
  final String? updatedAt;
  final CarMakeModel? make;
  final CarMakeModel? model;
  final List<Image>? images;

  const CarModel({
    this.id,
    this.description,
    this.saveID,
    this.business,
    this.year,
    this.priceType,
    this.price,
    this.minPrice,
    this.condition,
    this.rangePrice,
    this.mileage,
    this.bodyType,
    this.fuelType,
    this.transmission,
    this.color,
    this.availabilityFrom,
    this.availabilityTo,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.make,
    this.model,
    this.images,
  });

  factory CarModel.fromJson(Map<String, dynamic> json, {int? saveID}) =>
      CarModel(
        id: json['id'] as int?,
        description: json['description'] as String?,
        saveID: saveID,
        business: json['business'] == null
            ? null
            : BusinessModel.fromJson(json['business'] as Map<String, dynamic>),
        year: json['year'] as String?,
        priceType: json['price_type'] as String?,
        price: json['price'] as String?,
        condition: json['car_condition'] as String?,
        minPrice: json['min_price'] as dynamic,
        rangePrice: json['range_price'] as dynamic,
        mileage: json['mileage'] as String?,
        bodyType: json['body_type'] as String?,
        fuelType: json['fuel_type'] as String?,
        transmission: json['transmission'] as String?,
        color: json['color'] as String?,
        availabilityFrom: json['availability_from'] as String?,
        availabilityTo: json['availability_to'] as String?,
        status: json['status'] as String?,
        createdAt: json['created_at'] as String?,
        updatedAt: json['updated_at'] as String?,
        make: json['make'] == null
            ? null
            : CarMakeModel.fromJson(json['make'] as Map<String, dynamic>),
        model: json['model'] == null
            ? null
            : CarMakeModel.fromJson(json['model'] as Map<String, dynamic>),
        images: (json['images'] as List<dynamic>?)
            ?.map((e) => Image.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'description': description,
        'business': business?.toJson(),
        'year': year,
        'price_type': priceType,
        'price': price,
        'min_price': minPrice,
        'range_price': rangePrice,
        'mileage': mileage,
        'body_type': bodyType,
        'fuel_type': fuelType,
        'transmission': transmission,
        'color': color,
        'availability_from': availabilityFrom,
        'availability_to': availabilityTo,
        'status': status,
        'condition': condition,
        'created_at': createdAt,
        'updated_at': updatedAt,
        'make': make?.toJson(),
        'model': model?.toJson(),
        'images': images?.map((e) => e.toJson()).toList(),
      };

  @override
  List<Object?> get props {
    return [
      id,
      description,
      business,
      year,
      priceType,
      price,
      minPrice,
      rangePrice,
      mileage,
      bodyType,
      fuelType,
      transmission,
      color,
      availabilityFrom,
      availabilityTo,
      condition,
      status,
      createdAt,
      updatedAt,
      make,
      model,
      images,
    ];
  }
}
