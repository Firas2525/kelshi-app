import 'package:equatable/equatable.dart';
import 'filters_value_model.dart';

class FiltersModel extends Equatable {
  final List<FiltersValueModel>? offeringType;
  final List<FiltersValueModel>? status;
  final List<FiltersValueModel>? furnishingStatus;
  final List<FiltersValueModel>? propertyCondition;
  final List<FiltersValueModel>? propertyType;

  const FiltersModel({
    this.offeringType,
    this.status,
    this.furnishingStatus,
    this.propertyCondition,
    this.propertyType,
  });

  factory FiltersModel.fromJson(Map<String, dynamic> json) => FiltersModel(
        offeringType: (json['offering_type'] as List<dynamic>?)
            ?.map((e) => FiltersValueModel.fromJson(e as Map<String, dynamic>))
            .toList(),
        status: (json['status'] as List<dynamic>?)
            ?.map((e) => FiltersValueModel.fromJson(e as Map<String, dynamic>))
            .toList(),
        furnishingStatus: (json['furnishing_status'] as List<dynamic>?)
            ?.map((e) => FiltersValueModel.fromJson(e as Map<String, dynamic>))
            .toList(),
        propertyCondition: (json['property_condition'] as List<dynamic>?)
            ?.map((e) => FiltersValueModel.fromJson(e as Map<String, dynamic>))
            .toList(),
        propertyType: (json['property_type'] as List<dynamic>?)
            ?.map((e) => FiltersValueModel.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'offering_type': offeringType?.map((e) => e.toJson()).toList(),
        'status': status?.map((e) => e.toJson()).toList(),
        'furnishing_status': furnishingStatus?.map((e) => e.toJson()).toList(),
        'property_condition':
            propertyCondition?.map((e) => e.toJson()).toList(),
        'property_type': propertyType?.map((e) => e.toJson()).toList(),
      };

  @override
  List<Object?> get props {
    return [
      offeringType,
      status,
      furnishingStatus,
      propertyCondition,
      propertyType,
    ];
  }
}
