import 'package:equatable/equatable.dart';
import 'package:super_app/features/healthcare/data/models/clinic_model.dart';
import 'package:super_app/features/healthcare/data/models/pharmacy_model.dart';

class HealthcareModel extends Equatable {
  final List<PharmacyModel> pharmacies;
  final List<ClinicModel> clinics;

  const HealthcareModel({
    required this.pharmacies,
    required this.clinics,
  });

  @override
  List<Object?> get props => [
        pharmacies,
        clinics,
      ];
}
