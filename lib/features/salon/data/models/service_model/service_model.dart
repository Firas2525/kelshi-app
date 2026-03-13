import 'package:equatable/equatable.dart';

import 'available_day.dart';
import 'business.dart';
import 'service_schedule.dart';

class ServiceModel extends Equatable {
  final int? id;
  final bool? isActive;
  final String? name;
  final String? price;
  final String? image;
  final List<dynamic>? types;
  final List<dynamic>? workingHours;
  final List<AvailableDay>? availableDays;
  final String? startDate;
  final String? endDate;
  final int? maxBookingsPerDay;
  final List<ServiceSchedule>? serviceSchedules;
  final BusinessModel? business;

  const ServiceModel({
    this.id,
    this.isActive,
    this.name,
    this.price,
    this.image,
    this.types,
    this.workingHours,
    this.availableDays,
    this.startDate,
    this.endDate,
    this.maxBookingsPerDay,
    this.serviceSchedules,
    this.business,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) => ServiceModel(
        id: json['id'] as int?,
        isActive: json['is_active'] as bool?,
        name: json['name'] as String?,
        price: json['price'] as String?,
        image: json['image'] as String?,
        types: json['types'] as List<dynamic>?,
        workingHours: json['working_hours'] as List<dynamic>?,
        availableDays: (json['available_days'] as List<dynamic>?)
            ?.map((e) => AvailableDay.fromJson(e as Map<String, dynamic>))
            .toList(),
        startDate: json['start_date'] as String?,
        endDate: json['end_date'] as String?,
        maxBookingsPerDay: json['max_bookings_per_day'] as int?,
        serviceSchedules: (json['service_schedules'] as List<dynamic>?)
            ?.map((e) => ServiceSchedule.fromJson(e as Map<String, dynamic>))
            .toList(),
        business: json['business'] == null
            ? null
            : BusinessModel.fromJson(json['business'] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'is_active': isActive,
        'name': name,
        'price': price,
        'image': image,
        'types': types,
        'working_hours': workingHours,
        'available_days': availableDays?.map((e) => e.toJson()).toList(),
        'start_date': startDate,
        'end_date': endDate,
        'max_bookings_per_day': maxBookingsPerDay,
        'service_schedules': serviceSchedules?.map((e) => e.toJson()).toList(),
        'business': business?.toJson(),
      };

  @override
  List<Object?> get props {
    return [
      id,
      isActive,
      name,
      price,
      image,
      types,
      workingHours,
      availableDays,
      startDate,
      endDate,
      maxBookingsPerDay,
      serviceSchedules,
      business,
    ];
  }
}
