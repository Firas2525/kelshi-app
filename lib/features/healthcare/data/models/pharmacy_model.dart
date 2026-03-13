import 'package:equatable/equatable.dart';
import '../../../home/data/models/business_model/working_time.dart';
import 'package:equatable/equatable.dart';
import 'review_model.dart';
class PharmacyModel extends Equatable {
  final int id;
  final String type;
  final String email;
  final String phone;
  final bool isActive;
  final bool homeVisit;
  final bool callBooking;
  final String name;
  final String address;
  final String contactInfo;
  final String generalInfo;
  final String timeInfo;
  final String description;

  final City city;
  final List<String> images;

  final String lat;
  final String lng;
  final String logo;

  final List<WorkingTime> workingTimes;
  final List<ClosedDate> closedDates;

  final List<dynamic> services;
  final List<dynamic> additionalServices;

  final bool isSaved;
  final List<Review> reviews;
  final dynamic avgRate;
  final String distance;
  const PharmacyModel({
    required this.id,
    required this.type,
    required this.email,
    required this.phone,
    required this.isActive,
    required this.homeVisit,
    required this.callBooking,
    required this.name,
    required this.address,
    required this.contactInfo,
    required this.generalInfo,
    required this.timeInfo,
    required this.description,
    required this.city,
    required this.images,
    required this.lat,
    required this.lng,
    required this.logo,
    required this.workingTimes,
    required this.closedDates,
    required this.services,
    required this.additionalServices,
    required this.isSaved,
    required this.reviews,
    required this.avgRate,
    required this.distance,
  });

  factory PharmacyModel.fromJson(Map<String, dynamic> json) {
    return PharmacyModel(
      id: json['id'] ?? 0,
      type: json['type'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      isActive: json['is_active'] ?? false,
      homeVisit: json['home_visit'] ?? false,
      callBooking: json['call_booking'] ?? false,
      name: json['name'] ?? '',
      address: json['address'] ?? '',
      contactInfo: json['contact_info'] ?? '',
      generalInfo: json['general_info'] ?? '',
      timeInfo: json['time_info'] ?? '',
      description: json['description'] ?? '',
      distance: json['distance'] ?? '',

      city: City.fromJson(json['city'] ?? {}),

      images: (json['images'] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toList(),

      lat: json['lat']?.toString() ?? '',
      lng: json['lng']?.toString() ?? '',

      logo: json['logo'] ?? '',

      workingTimes: (json['working_times'] as List<dynamic>? ?? [])
          .map((e) => WorkingTime.fromJson(e))
          .toList(),

      closedDates: (json['closed_date'] as List<dynamic>? ?? [])
          .map((e) => ClosedDate.fromJson(e))
          .toList(),

      services: json['services'] ?? [],
      additionalServices: json['additional_services'] ?? [],

      isSaved: json['is_saved'] ?? false,

      reviews: (json['reviews'] as List<dynamic>? ?? [])
          .map((e) => Review.fromJson(e))
          .toList(),

      avgRate: json['avg_rate'],
    );
  }

  @override
  List<Object?> get props => [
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
    closedDates,
    services,
    additionalServices,
    isSaved,
    reviews,
    avgRate,
    distance,
  ];
}


class City extends Equatable {
  final int id;
  final String? image;
  final String name;
  final bool isActive;

  const City({
    required this.id,
    required this.image,
    required this.name,
    required this.isActive,
  });

  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      id: json['id'] ?? 0,
      image: json['image'],
      name: json['name'] ?? '',
      isActive: json['is_active'] ?? false,
    );
  }

  @override
  List<Object?> get props => [id, image, name, isActive];
}

class ClosedDate extends Equatable {
  final String date;
  final bool isClosed;

  const ClosedDate({
    required this.date,
    required this.isClosed,
  });

  factory ClosedDate.fromJson(Map<String, dynamic> json) {
    return ClosedDate(
      date: json['date'] ?? '',
      isClosed: json['is_closed'] ?? false,
    );
  }

  @override
  List<Object?> get props => [date, isClosed];
}
