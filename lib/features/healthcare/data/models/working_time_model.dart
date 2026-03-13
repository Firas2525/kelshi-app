import 'package:equatable/equatable.dart';

class WorkingTime extends Equatable {
  final int id;
  final int businessId;
  final String day;
  final String? startTime;
  final String? endTime;
  final bool isClosed;
  final int maxBookingsPerDay;
  final DateTime createdAt;
  final DateTime updatedAt;

  const WorkingTime({
    required this.id,
    required this.businessId,
    required this.day,
    this.startTime,
    this.endTime,
    required this.isClosed,
    required this.maxBookingsPerDay,
    required this.createdAt,
    required this.updatedAt,
  });

  factory WorkingTime.fromJson(Map<String, dynamic> json) {
    return WorkingTime(
      id: json['id'] ?? 0,
      businessId: json['business_id'] ?? 0,
      day: json['day'] ?? '',
      startTime: json['start_time'],
      endTime: json['end_time'],
      isClosed: json['is_closed'] == 1 || json['is_closed'] == true,
      maxBookingsPerDay: json['max_bookings_per_day'] ?? 0,
      createdAt: DateTime.tryParse(json['created_at'] ?? '') ?? DateTime.now(),
      updatedAt: DateTime.tryParse(json['updated_at'] ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'business_id': businessId,
      'day': day,
      'start_time': startTime,
      'end_time': endTime,
      'is_closed': isClosed ? 1 : 0,
      'max_bookings_per_day': maxBookingsPerDay,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [
    id,
    businessId,
    day,
    startTime,
    endTime,
    isClosed,
    maxBookingsPerDay,
    createdAt,
    updatedAt,
  ];
}
