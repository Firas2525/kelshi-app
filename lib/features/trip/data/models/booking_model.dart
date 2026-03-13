import 'package:equatable/equatable.dart';
import 'trip_model.dart';

class BookingModel extends Equatable {
  final int id;
  final TripModel trip;
  final String status;
  final String date;
  final List<int> seats;
  final int numberOfSeats;
  final List<String> travelerNames;

  const BookingModel({
    required this.id,
    required this.trip,
    required this.status,
    required this.date,
    required this.seats,
    required this.numberOfSeats,
    required this.travelerNames,
  });
  factory BookingModel.fromJson(Map<String, dynamic> json) {
    int parseInt(dynamic value) {
      if (value == null) return 0;
      if (value is int) return value;
      if (value is String) return int.tryParse(value) ?? 0;
      return 0;
    }

    return BookingModel(
      id: parseInt(json['id']),
      trip: TripModel.fromJson(json['trip'] ?? {}),
      status: json['status']?.toString() ?? '',
      date: json['date']?.toString() ?? '',
      seats: (json['seats'] as List?)
          ?.map((e) => parseInt(e))
          .toList()
          ?? [],
      numberOfSeats: parseInt(json['number_of_seats']),
      travelerNames:
      (json['traveler_names'] as List?)
          ?.map((e) => e.toString())
          .toList()
          ?? [],
    );
  }


  @override
  List<Object?> get props => [
        id,
        trip,
        status,
        date,
        seats,
        numberOfSeats,
        travelerNames,
      ];
}
