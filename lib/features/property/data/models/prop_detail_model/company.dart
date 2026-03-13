import 'package:equatable/equatable.dart';

import 'city.dart';
import 'working_time.dart';

class Company extends Equatable {
  final int? id;
  final String? type;
  final String? email;
  final String? phone;
  final bool? isActive;
  final bool? homeVisit;
  final bool? callBooking;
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
  final dynamic avgRate;
  final List<dynamic>? reviews;

  const Company({
    this.id,
    this.type,
    this.email,
    this.phone,
    this.isActive,
    this.homeVisit,
    this.callBooking,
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
    this.avgRate,
    this.reviews,
  });

  factory Company.fromJson(Map<String, dynamic> json) => Company(
        id: json['id'] as int?,
        type: json['type'] as String?,
        email: json['email'] as String?,
        phone: json['phone'] as String?,
        isActive: json['is_active'] as bool?,
        homeVisit: json['home_visit'] as bool?,
        callBooking: json['call_booking'] as bool?,
        name: json['name'] as String?,
        address: json['address'] as String?,
        contactInfo: json['contact_info'] as String?,
        generalInfo: json['general_info'] as String?,
        timeInfo: json['time_info'] as String?,
        description: json['description'] as String?,
        city: json['city'] == null
            ? null
            : City.fromJson(json['city'] as Map<String, dynamic>),
        images: json['images'] == null
            ? null
            : (json['images'] as List).map((e) => e.toString()).toList(),
        lat: json['lat'] as String?,
        lng: json['lng'] as String?,
        logo: json['logo'] as String?,
        workingTimes: (json['working_times'] as List<dynamic>?)
            ?.map((e) => WorkingTime.fromJson(e as Map<String, dynamic>))
            .toList(),
        avgRate: json['avg_rate'] as dynamic,
        reviews: json['reviews'] as List<dynamic>?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type,
        'email': email,
        'phone': phone,
        'is_active': isActive,
        'home_visit': homeVisit,
        'call_booking': callBooking,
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
        'avg_rate': avgRate,
        'reviews': reviews,
      };

  @override
  List<Object?> get props {
    return [
      id,
      type,
      email,
      phone,
      isActive,
      homeVisit,
      callBooking,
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
      avgRate,
      reviews,
    ];
  }
}
