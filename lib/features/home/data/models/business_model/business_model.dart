import 'package:equatable/equatable.dart';
import 'city.dart';
import 'working_time.dart';

class BusinessModel extends Equatable {
  final int? id;
  final String? type;
  final bool? isActive;
  final String? name;
  final String? address;
  final String? contactInfo;
  final String? generalInfo;
  final String? timeInfo;
  final String? description;
  final City? city;
  final List<String>? images;
  final String? lat;
  final String? lng;
  final String? logo;
  final List<WorkingTime>? workingTimes;

  const BusinessModel({
    this.id,
    this.type,
    this.isActive,
    this.name,
    this.address,
    this.contactInfo,
    this.generalInfo,
    this.timeInfo,
    this.description,
    this.city,
    this.images,
    this.lat,
    this.lng,
    this.logo,
    this.workingTimes,
  });

  factory BusinessModel.fromJson(Map<String, dynamic> json) => BusinessModel(
    id: json['id'] as int?,
    type: json['type'] as String?,
    isActive: json['is_active'] as bool?,
    name: json['name'] as String?,
    address: json['address'] as String?,
    contactInfo: json['contact_info'] as String?,
    generalInfo: json['general_info'] as String?,
    timeInfo: json['time_info'] as String?,
    description: json['description'] as String?,
    city: json['city'] == null
        ? null
        : City.fromJson(json['city'] as Map<String, dynamic>),
    images: (json['images'] as List<dynamic>?)
        ?.map((e) => e.toString())
        .toList(),
    lat: json['lat'] as String?,
    lng: json['lng'] as String?,
    logo: json['logo'] as String?,
    workingTimes: (json['working_times'] as List<dynamic>?)
        ?.map((e) => WorkingTime.fromJson(e as Map<String, dynamic>))
        .toList(),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'type': type,
    'is_active': isActive,
    'name': name,
    'address': address,
    'contact_info': contactInfo,
    'general_info': generalInfo,
    'time_info': timeInfo,
    'description': description,
    'city': city?.toJson(),
    'images': images,
    'lat': lat,
    'lng': lng,
    'logo': logo,
    'working_times': workingTimes?.map((e) => e.toJson()).toList(),
  };

  @override
  List<Object?> get props => [
    id,
    type,
    isActive,
    name,
    address,
    contactInfo,
    generalInfo,
    timeInfo,
    description,
    city,
    images,
    lat,
    lng,
    logo,
    workingTimes,
  ];
}
