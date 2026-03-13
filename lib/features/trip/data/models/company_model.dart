import 'package:equatable/equatable.dart';
import 'package:super_app/features/trip/data/models/trip_model.dart';
import 'working_time.dart';
import 'city_model.dart';

class CompanyModel extends Equatable {
  final int id;
  final String type;
  final String? email;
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
  final double lat;
  final double lng;
  final String logo;
  final List<ClosedDate> closedDates;
  final List<Service> services;
  final List<Service> additionalServices;
  final List<TripModel> trips;
  final List<Stop> stops;

  const CompanyModel({
    required this.id,
    required this.type,
    this.email,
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
    required this.stops,
    required this.logo,
    required this.closedDates,
    required this.services,
    required this.additionalServices,
    required this.trips,
  });

  factory CompanyModel.fromJson(Map<String, dynamic> json) {
    return CompanyModel(
      id: json['id'] ?? 0,
      type: json['type'] ?? '',
      email: json['email'],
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
      city: City.fromJson(json['city'] ?? {}),
      images:
          (json['images'] as List?)?.map((e) => e.toString()).toList() ?? [],
      lat: double.tryParse(json['lat'].toString()) ?? 0,
      lng: double.tryParse(json['lng'].toString()) ?? 0,
      logo: json['logo'] ?? '',
      closedDates: (json['closed_date'] as List?)
              ?.map((e) => ClosedDate.fromJson(e))
              .toList() ??
          [],
      stops: (json['stop_company'] as List?)
              ?.map((e) => Stop.fromJson(e))
              .toList() ??
          [],
      services: (json['services'] as List?)
              ?.map((e) => Service.fromJson(e))
              .toList() ??
          [],
      additionalServices: (json['additional_services'] as List?)
              ?.map((e) => Service.fromJson(e))
              .toList() ??
          [],
      trips: (json['trips']?['data'] as List?)
              ?.map((e) => TripModel.fromJson(e))
              .toList() ??
          [],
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
        closedDates,
        services,
        additionalServices,
        trips,
      ];
}

/// ----------------------
/// 🔹 ClosedDate Model
/// ----------------------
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

/// ----------------------
/// 🔹 Service Model
/// ----------------------
class Service extends Equatable {
  final int? id;
  final String? name;
  final String? description;

  const Service({this.id, this.name, this.description});

  factory Service.fromJson(Map<String, dynamic> json) {
    return Service(
      id: json['id'],
      name: json['name'],
      description: json['description'],
    );
  }

  @override
  List<Object?> get props => [id, name, description];
}

/// ----------------------
/// 🔹 Trip Model
/// ----------------------
