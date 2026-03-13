part of 'healthcare_bloc.dart';

abstract class HealthcareEvent extends Equatable {
  const HealthcareEvent();

  @override
  List<Object> get props => [];
}

class GetHealthcareItemsEvent extends HealthcareEvent {
  final GetHealthcareParameters getHealthcareParameters;

  const GetHealthcareItemsEvent({required this.getHealthcareParameters});

  @override
  List<Object> get props => [getHealthcareParameters];
}

class GetDoctorsAndNursesEvent extends HealthcareEvent {
  final GetDoctorsAndNursesParameters getDoctorsAndNursesParameters;

  const GetDoctorsAndNursesEvent({required this.getDoctorsAndNursesParameters});

  @override
  List<Object> get props => [];
}

class GetDoctorsEvent extends HealthcareEvent {
  final GetDoctorsParameters getDoctorsParameters;

  const GetDoctorsEvent({required this.getDoctorsParameters});

  @override
  List<Object> get props => [];
}

class GetNursesEvent extends HealthcareEvent {
  final GetNursesParameters getNursesParameters;

  const GetNursesEvent({required this.getNursesParameters});

  @override
  List<Object> get props => [];
}

class GetPharmaciesEvent extends HealthcareEvent {
  final GetPharmaciesParameters getPharmaciesParameters;

  const GetPharmaciesEvent({required this.getPharmaciesParameters});

  @override
  List<Object> get props => [];
}

class GetHospitalsEvent extends HealthcareEvent {
  final GetHospitalsParameters getHospitalsParameters;

  const GetHospitalsEvent({required this.getHospitalsParameters});

  @override
  List<Object> get props => [];
}

class GetLaboratoriesEvent extends HealthcareEvent {
  final GetLaboratoryParameters getLaboratoryParameters;

  const GetLaboratoriesEvent({required this.getLaboratoryParameters});

  @override
  List<Object> get props => [];
}

class GetRadiologiesEvent extends HealthcareEvent {
  final GetRadiologyParameters getRadiologyParameters;

  const GetRadiologiesEvent({required this.getRadiologyParameters});

  @override
  List<Object> get props => [];
}

class GetClinicsEvent extends HealthcareEvent {
  final GetClinicsParameters getClinicsParameters;

  const GetClinicsEvent({required this.getClinicsParameters});

  @override
  List<Object> get props => [];
}

class GetProductsEvent extends HealthcareEvent {
  final GetProductsParameters getProductsParameters;

  const GetProductsEvent({required this.getProductsParameters});

  @override
  List<Object> get props => [getProductsParameters];
}

class BookClinicEvent extends HealthcareEvent {
  final BookClinicParameters bookClinicParameters;

  const BookClinicEvent({required this.bookClinicParameters});

  @override
  List<Object> get props => [bookClinicParameters];
}

class AddReviewEvent extends HealthcareEvent {
  final AddRateParameters addRateParameters;

  const AddReviewEvent({required this.addRateParameters});

  @override
  List<Object> get props => [addRateParameters];
}

class GetClinicByIdEvent extends HealthcareEvent {
  final GetBusinessByIdParameters getBusinessByIdParameters;

  const GetClinicByIdEvent({required this.getBusinessByIdParameters});
  @override
  List<Object> get props => [getBusinessByIdParameters];
}

class GetDoctorByIdEvent extends HealthcareEvent {
  final GetBusinessByIdParameters getBusinessByIdParameters;

  const GetDoctorByIdEvent({required this.getBusinessByIdParameters});
  @override
  List<Object> get props => [getBusinessByIdParameters];
}

class GetHospitalByIdEvent extends HealthcareEvent {
  final GetHospitalParameters getHospitalParameters;
  const GetHospitalByIdEvent({required this.getHospitalParameters});
  @override
  List<Object> get props => [getHospitalParameters];
}

class GetRadiologyByIdEvent extends HealthcareEvent {
  final GetRadiologyByIdParameters getRadiologyByIdParameters;
  const GetRadiologyByIdEvent({required this.getRadiologyByIdParameters});
  @override
  List<Object> get props => [getRadiologyByIdParameters];
}

class GetLaboratoryByIdEvent extends HealthcareEvent {
  final GetLaboratoryByIdParameters getLaboratoryByIdParameters;
  const GetLaboratoryByIdEvent({required this.getLaboratoryByIdParameters});
  @override
  List<Object> get props => [getLaboratoryByIdParameters];
}

class GetPharmacyByIdEvent extends HealthcareEvent {
  final GetBusinessByIdParameters getBusinessByIdParameters;

  const GetPharmacyByIdEvent({required this.getBusinessByIdParameters});
  @override
  List<Object> get props => [getBusinessByIdParameters];
}