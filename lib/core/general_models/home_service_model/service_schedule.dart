import 'package:equatable/equatable.dart';
import 'available_hours_model.dart';

class ServiceSchedule extends Equatable {
  final String? date;
  final List<AvailableHoursModel>? availableHours;

  const ServiceSchedule({this.date, this.availableHours});

  factory ServiceSchedule.fromJson(Map<String, dynamic> json) {
    return ServiceSchedule(
      date: json['date'] as String?,
      availableHours: (json['available_hours'] as List<dynamic>?)
          ?.map((e) => AvailableHoursModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'date': date,
        'available_hours': availableHours?.map((e) => e.toJson()).toList(),
      };

  @override
  List<Object?> get props => [date, availableHours];
}
