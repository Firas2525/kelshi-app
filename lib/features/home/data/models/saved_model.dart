
import 'package:equatable/equatable.dart';
import 'package:super_app/features/healthcare/data/models/doctor_model.dart';
import 'package:super_app/features/home/data/models/prop_model/prop_model.dart';

import '../../../healthcare/data/models/laboratory_model.dart';
import '../../../healthcare/data/models/radiology_model.dart';
import 'business_model/business_model.dart';

class SavedModel extends Equatable {
  final List<PropModel> properties;
  final List<BusinessModel> businesses;
  final List<DoctorModel> doctors;
  final List<LaboratoryModel> laboratories;
  final List<RadiologyModel> radiologies;

  const SavedModel({
    required this.properties,
    required this.businesses,
    required this.doctors,
    required this.laboratories,
    required this.radiologies,
  });

  @override
  List<Object?> get props => [businesses, properties,doctors,laboratories,radiologies];
}

class SaveItemModel extends Equatable {
  final PropModel? property;
  final BusinessModel? business;
  final DoctorModel? doctor;
  final LaboratoryModel? laboratory;
  final RadiologyModel? radiology;

  const SaveItemModel({
    required this.property,
    required this.laboratory,
    required this.business,
    required this.radiology ,
    required this.doctor,
  });

  @override
  List<Object?> get props => [business, property,doctor];
}