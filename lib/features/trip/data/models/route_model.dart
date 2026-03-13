import 'package:equatable/equatable.dart';
import 'city_model.dart';

class RouteModel extends Equatable {
  final int id;
  final City fromCity;
  final City toCity;
  final int distance;
  final int duration;
  final String vehicleType;
  final String vehicleModel;
  final String vehicleImage;

  const RouteModel({
    required this.id,
    required this.fromCity,
    required this.toCity,
    required this.distance,
    required this.duration,
    required this.vehicleType,
    required this.vehicleModel,
    required this.vehicleImage,
  });

  factory RouteModel.fromJson(Map<String, dynamic> json) {
    int parseInt(dynamic value) {
      if (value == null) return 0;
      if (value is int) return value;
      if (value is String) return int.tryParse(value) ?? 0;
      return 0;
    }

    return RouteModel(
      id: parseInt(json['id']),
      fromCity: City.fromJson(json['from_city'] ?? {}),
      toCity: City.fromJson(json['to_city'] ?? {}),
      distance: parseInt(json['distance']),
      duration: parseInt(json['duration']),
      vehicleType:
          json['vehicle_type'] != null ? json['vehicle_type'].toString() : '',
      vehicleModel:
          json['vehicle_model'] != null ? json['vehicle_model'].toString() : '',
      vehicleImage: json['vehicle_image'] ?? '',
    );
  }

  @override
  List<Object?> get props => [
        id,
        fromCity,
        toCity,
        distance,
        duration,
        vehicleType,
        vehicleModel,
        vehicleImage
      ];
}
