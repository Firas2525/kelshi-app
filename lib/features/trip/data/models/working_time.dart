import 'package:equatable/equatable.dart';

class WorkingTime extends Equatable {
  final int id;
  final int businessId;
  final String day;
  final String? startTime;
  final String? endTime;
  final int isClosed;
  final String createdAt;
  final String updatedAt;

  const WorkingTime({
    required this.id,
    required this.businessId,
    required this.day,
    required this.startTime,
    required this.endTime,
    required this.isClosed,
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
      isClosed: json['is_closed'] ?? 0,
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }

  @override
  List<Object?> get props =>
      [id, businessId, day, startTime, endTime, isClosed, createdAt, updatedAt];
}
