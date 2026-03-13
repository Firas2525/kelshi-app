import 'package:equatable/equatable.dart';

class WorkingTimeModel extends Equatable {
  final int? id;
  final int? businessId;
  final String? day;
  final String? startTime;
  final String? endTime;
  final int? isClosed;
  final int? maxBookingsPerDay;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const WorkingTimeModel({
    this.id,
    this.businessId,
    this.day,
    this.startTime,
    this.endTime,
    this.isClosed,
    this.maxBookingsPerDay,
    this.createdAt,
    this.updatedAt,
  });

  factory WorkingTimeModel.fromJson(Map<String, dynamic> json) {
    return WorkingTimeModel(
      id: json['id'] as int?,
      businessId: json['business_id'] as int?,
      day: json['day'] as String?,
      startTime: json['start_time'] as String?,
      endTime: json['end_time'] as String?,
      isClosed: json['is_closed'] as int?,
      maxBookingsPerDay: json['max_bookings_per_day'] as int?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'business_id': businessId,
        'day': day,
        'start_time': startTime,
        'end_time': endTime,
        'is_closed': isClosed,
        'max_bookings_per_day': maxBookingsPerDay,
        'created_at': createdAt?.toIso8601String(),
        'updated_at': updatedAt?.toIso8601String(),
      };

  @override
  List<Object?> get props {
    return [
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
}
