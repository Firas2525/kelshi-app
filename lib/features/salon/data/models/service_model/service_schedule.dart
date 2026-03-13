import 'package:equatable/equatable.dart';

class ServiceSchedule extends Equatable {
  final int? id;
  final String? date;
  final String? day;

  const ServiceSchedule({this.id, this.date, this.day});

  factory ServiceSchedule.fromJson(Map<String, dynamic> json) {
    return ServiceSchedule(
      id: json['id'] as int?,
      date: json['date'] as String?,
      day: json['day'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'date': date,
        'day': day,
      };

  @override
  List<Object?> get props => [id, date, day];
}
