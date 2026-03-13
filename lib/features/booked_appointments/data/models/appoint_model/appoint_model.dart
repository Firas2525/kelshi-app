import 'package:equatable/equatable.dart';
import '../../../../healthcare/data/models/doctor_model.dart';

import '../../../../../core/general_models/home_service_model/g_model_service.dart';
import 'status.dart';

class AppointModel extends Equatable {
  final int? id;
  final String? date;
  final String? time;
  final DoctorModel? doctor;
  final Status? status;
  final GModelService? service;

  const AppointModel({
    this.id,
    this.date,
    this.time,
    this.doctor,
    this.status,
    this.service,
  });

  factory AppointModel.fromJson(Map<String, dynamic> json) => AppointModel(
        id: json['id'] as int?,
        date: json['date'] as String?,
        time: json['time'] as String?,
        doctor: json['doctor'] != null
            ? DoctorModel.fromJson(json['doctor'] as Map<String, dynamic>)
            : null,
        status: json['status'] != null
            ? Status.fromJson(json['status'] as Map<String, dynamic>)
            : null,
        service: json['service'] != null
            ? GModelService.fromJson(json['service'] as Map<String, dynamic>)
            : null,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'date': date,
        'time': time,
        'doctor': doctor?.toJson(),
        'status': status?.toJson(),
        'service': service?.toJson(),
      };

  @override
  List<Object?> get props => [id, date, time, doctor, status, service];
}
