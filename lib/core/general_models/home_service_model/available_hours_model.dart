import 'package:equatable/equatable.dart';

class AvailableHoursModel extends Equatable {
  final String? startTime;
  final String? endTime;

  const AvailableHoursModel({this.startTime, this.endTime});

  factory AvailableHoursModel.fromJson(Map<String, dynamic> json) {
    return AvailableHoursModel(
      startTime: json['start_time'] as String?,
      endTime: json['end_time'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'start_time': startTime,
        'end_time': endTime,
      };

  @override
  List<Object?> get props => [startTime, endTime];
}
