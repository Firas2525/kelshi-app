import 'package:equatable/equatable.dart';
import 'package:super_app/features/trip/data/models/route_model.dart';

import 'package:super_app/features/trip/data/models/company_model.dart';

class TripModel extends Equatable {
  final int id;
  final String number;
  final List<String> daysOfWeek;
  final String departureTime;
  final String price;
  final String priceOneWay;
  final String? date;
  final RouteModel route;
  final CompanyModel company;
  final int seatsAvailable;
  final int availableSeats;
  final bool canBook;
  final List<dynamic> reservedSeats;
  final List<Stop> stops;

  const TripModel({
    required this.id,
    required this.number,
    required this.daysOfWeek,
    required this.departureTime,
    required this.price,
    required this.route,
    required this.company,
    required this.seatsAvailable,
    required this.availableSeats,
    required this.canBook,
    required this.stops,
    required this.reservedSeats,
    required this.priceOneWay,
     this.date,
  });

  factory TripModel.fromJson(Map<String, dynamic> json) {
    int parseInt(dynamic value) {
      if (value == null) return 0;
      if (value is int) return value;
      if (value is String) return int.tryParse(value) ?? 0;
      return 0;
    }

    return TripModel(
      id: parseInt(json['id']),
      number: json['number'] ?? '',
      daysOfWeek: List<String>.from(json['days_of_week'] ?? []),
      departureTime: json['departure_time'] ?? '',
      price: json['price'] != null ? json['price'].toString() : '',
      route: RouteModel.fromJson(json['route'] ?? {}),
      company: CompanyModel.fromJson(json['company'] ?? {}),
      seatsAvailable: parseInt(json['seats_available']),
      availableSeats: parseInt(json['available_seats']),
      canBook: json['can_book'] ?? false,
      priceOneWay:  json['price_one_way'] != null ? json['price_one_way'].toString() : '',
      reservedSeats: json['reserved_seats'] ?? [],
      date: json['date'],
      stops: (json['stops'] as List?)
          ?.map((e) => Stop.fromJson(e))
          .toList() ??
          [],
    );
  }

  @override
  List<Object?> get props => [
        id,
        number,
        daysOfWeek,
        departureTime,
        price,
        route,
        company,
        seatsAvailable,
        availableSeats,
        canBook,
        reservedSeats,
        stops,
    priceOneWay
      ];
}

class Stop extends Equatable {
  final String name;
  final int order;
  final String duration;

  const Stop({
    required this.name,
    required this.order,
    required this.duration,
  });

  factory Stop.fromJson(Map<String, dynamic> json) {
    return Stop(
      name: json['name'] ?? '',
      order: json['order'] ?? 0,
      duration: json['duration'] ?? '',
    );
  }

  @override
  List<Object?> get props => [name, order, duration];
}