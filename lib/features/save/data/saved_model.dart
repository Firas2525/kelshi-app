import 'package:equatable/equatable.dart';
import 'package:super_app/features/healthcare/data/models/doctor_model.dart';
import 'package:super_app/features/home/data/models/prop_model/prop_model.dart';

import '../../home/data/models/business_model/business_model.dart';

class SavedModel extends Equatable {
  final List<PropModel> properties;
  final List<BusinessModel> businesses;
  final List<DoctorModel> doctors;

  const SavedModel({
    required this.properties,
    required this.businesses,
    required this.doctors,
  });

  @override
  List<Object?> get props => [businesses, properties,doctors];
}

class SaveItemModel extends Equatable {
  final PropModel? property;
  final BusinessModel? business;
  final DoctorModel? doctor;

  const SaveItemModel({
    required this.property,
    required this.business,
    required this.doctor,
  });

  @override
  List<Object?> get props => [business, property,doctor];
}
