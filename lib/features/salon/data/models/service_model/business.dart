import 'package:equatable/equatable.dart';

import 'avg_review_model.dart';
import 'city.dart';
import 'closed_date.dart';
import 'review_model/review_model.dart';
import 'working_time_model.dart';

class BusinessModel extends Equatable {
  final int? id;
  final String? type;
  final dynamic email;
  final String? phone;
  final String? distinct;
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
  final List<ClosedDate>? closedDate;
  final List<dynamic>? services;
  final List<dynamic>? additionalServices;
  final bool? isSaved;
  final List<ReviewModel>? reviews;
  final AvgReviewModel? avgReviewModel;
  final List<WorkingTimeModel>? workingTimes;

  const BusinessModel(
      {this.id,
      this.type,
      this.email,
      this.phone,
      this.distinct,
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
      this.services,
      this.additionalServices,
      this.isSaved,
      this.reviews,
      this.avgReviewModel,
      this.workingTimes});

  factory BusinessModel.fromJson(Map<String, dynamic> json) => BusinessModel(
        id: json['id'] as int?,
        type: json['type'] as String?,
        email: json['email'] as dynamic,
        phone: json['phone'] as String?,
        distinct: json['distinct'] as String?,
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
        images: json['images'] as List<dynamic>?,
        lat: json['lat'] as String?,
        lng: json['lng'] as String?,
        logo: json['logo'] as String?,
        closedDate: (json['closed_date'] as List<dynamic>?)
            ?.map((e) => ClosedDate.fromJson(e as Map<String, dynamic>))
            .toList(),
        services: json['services'] as List<dynamic>?,
        additionalServices: json['additional_services'] as List<dynamic>?,
        isSaved: json['is_saved'] as bool?,
        reviews: (json['reviews'] as List<dynamic>?)
            ?.map((e) => ReviewModel.fromJson(e as Map<String, dynamic>))
            .toList(),
        avgReviewModel: json['avg_rate'] == null
            ? null
            : AvgReviewModel.fromJson(json['avg_rate']),
        workingTimes: (json['working_times'] as List<dynamic>?)
            ?.map((e) => WorkingTimeModel.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type,
        'email': email,
        'phone': phone,
        'distinct': distinct,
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
        'closed_date': closedDate?.map((e) => e.toJson()).toList(),
        'services': services,
        'additional_services': additionalServices,
        'is_saved': isSaved,
        'reviews': reviews?.map((e) => e.toJson()).toList(),
        'working_times': workingTimes?.map((e) => e.toJson()).toList(),
        'avg_rate': avgReviewModel?.toJson(),
      };

  @override
  List<Object?> get props {
    return [
      id,
      type,
      email,
      phone,
      distinct,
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
      closedDate,
      services,
      additionalServices,
      isSaved,
      reviews,
      workingTimes,
      avgReviewModel,
    ];
  }
}
