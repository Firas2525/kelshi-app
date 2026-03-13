import 'package:equatable/equatable.dart';

import '../service_model/working_time_model.dart';
import 'city.dart';
import 'closed_date.dart';

class SalonModel extends Equatable {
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
  final List<dynamic>? images;
  final String? lat;
  final String? lng;
  final String? logo;
  final List<WorkingTimeModel>? workingTimes;
  final List<ClosedDate>? closedDate;

  const SalonModel(
      {this.id,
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
      this.closedDate,
      this.workingTimes});

  factory SalonModel.fromJson(Map<String, dynamic> json) => SalonModel(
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
        description: (json['description'] as String?)?.replaceAll('&nbsp;', ' '),
        city: json['city'] == null
            ? null
            : City.fromJson(json['city'] as Map<String, dynamic>),
        images: json['images'] as List<dynamic>?,
        lat: json['lat'] as String?,
        lng: json['lng'] as String?,
        logo: json['logo'] as String?,
        closedDate: (json['closed_date'] as List<dynamic>?)
            ?.map((e) => ClosedDate.fromJson(e as Map<String, dynamic>))
            .toList(),
        workingTimes: (json['working_times'] as List<dynamic>?)
            ?.map((e) => WorkingTimeModel.fromJson(e as Map<String, dynamic>))
            .toList(),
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
        'closed_date': closedDate?.map((e) => e.toJson()).toList(),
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
      logo,workingTimes,
      closedDate,
    ];
  }
}
