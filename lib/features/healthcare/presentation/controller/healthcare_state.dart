part of 'healthcare_bloc.dart';

class HealthcareState extends Equatable {
  final RequestState healthcareState;
  final RequestState clinicsState;
  final RequestState pharmaciesState;
  final RequestState hospitalsState;
  final RequestState laboratoriesState;
  final RequestState radiologiesState;
  final RequestState getClinicByIdState;
  final RequestState getDoctorByIdState;
  final RequestState getPharmacyByIdState;
  final RequestState getHospitalByIdState;
  final RequestState getRadiologyByIdState;
  final RequestState getLaboratoryByIdState;
  final RequestState bookState;
  final RequestState productsState;
  final RequestState doctorState;
  final RequestState nurseState;
  final RequestState saveItemState;
  final RequestState reviewsState;
  final List<PharmacyModel> pharmacyList;
  final List<ClinicModel> clinicList;
  final List<Hospital> hospitalsList;
  final List<RadiologyModel> radiologiesList;
  final List<LaboratoryModel> laboratoriesList;
  final List<Product> productList;
  final List<DoctorModel> doctorList;
  final List<DoctorModel> nursesList;
  final List<DoctorModel> doctorClinicList;
  final List<DoctorModel> nursesClinicList;
  final HealthcareType? healthcareType;
  final GetPharmaciesParameters getPharmaciesParameters;
  final GetClinicsParameters getClinicsParameters;
  final GetDoctorsParameters getDoctorsParameters;
  final GetNursesParameters getNursesParameters;
  final GetHospitalsParameters getHospitalsParameters;
  final GetRadiologyParameters getRadiologiesParameters;
  final GetLaboratoryParameters getLaboratoriesParameters;
  PharmacyModel? pharmacy;
  ClinicModel? clinic;
  DoctorModel? doctor;
  Hospital? hospital;
  LaboratoryModel? laboratory;
  RadiologyModel? radiology;

  HealthcareState(
      {this.healthcareState = RequestState.loaded,
      this.getDoctorByIdState = RequestState.loaded,
      this.productsState = RequestState.loaded,
      this.doctorState = RequestState.loaded,
      this.nurseState = RequestState.loaded,
      this.saveItemState = RequestState.loaded,
      this.laboratoriesState = RequestState.loaded,
      this.radiologiesState = RequestState.loaded,
      this.bookState = RequestState.loaded,
      this.pharmaciesState = RequestState.loaded,
      this.clinicsState = RequestState.loaded,
      this.reviewsState = RequestState.loaded,
      this.getPharmacyByIdState = RequestState.loaded,
      this.getClinicByIdState = RequestState.loaded,
      this.getHospitalByIdState = RequestState.loading,
      this.getLaboratoryByIdState = RequestState.loading,
      this.getRadiologyByIdState = RequestState.loading,
      this.hospitalsState = RequestState.loaded,
      this.pharmacyList = const [],
      this.hospitalsList = const [],
      this.radiologiesList = const [],
      this.laboratoriesList = const [],
      this.clinicList = const [],
      this.productList = const [],
      this.doctorList = const [],
      this.nursesList = const [],
      this.doctorClinicList = const [],
      this.nursesClinicList = const [],
      this.getPharmaciesParameters = const GetPharmaciesParameters(
          paramsModel: ParamsModel(
              isEnd: false, objectType: ObjectType.healthcare, page: 1)),
      this.getLaboratoriesParameters = const GetLaboratoryParameters(
          paramsModel: ParamsModel(
              isEnd: false, objectType: ObjectType.healthcare, page: 1)),
      this.getRadiologiesParameters = const GetRadiologyParameters(
          paramsModel: ParamsModel(
              isEnd: false, objectType: ObjectType.healthcare, page: 1)),
      this.getHospitalsParameters = const GetHospitalsParameters(
          paramsModel: ParamsModel(
              isEnd: false, objectType: ObjectType.healthcare, page: 1)),
      this.getClinicsParameters = const GetClinicsParameters(
          paramsModel: ParamsModel(
              isEnd: false, objectType: ObjectType.healthcare, page: 1)),
      this.getNursesParameters = const GetNursesParameters(
          paramsModel: ParamsModel(
              isEnd: false, objectType: ObjectType.healthcare, page: 1)),
      this.getDoctorsParameters = const GetDoctorsParameters(
        paramsModel: ParamsModel(
            isEnd: false, objectType: ObjectType.healthcare, page: 1),
      ),
      this.pharmacy,
      this.doctor,
      this.clinic,
      this.hospital,
        this.laboratory,
        this.radiology,
      this.healthcareType});

  HealthcareState copyWith(
      {RequestState? healthcareState,
      RequestState? productsState,
      RequestState? doctorState,
      RequestState? pharmaciesState,
      RequestState? clinicsState,
      RequestState? hospitalsState,
      RequestState? laboratoriesState,
      RequestState? radiologiesState,
      RequestState? nurseState,
      RequestState? bookState,
      RequestState? saveItemState,
      RequestState? reviewsState,
      HealthcareType? healthcareType,
      RequestState? getClinicByIdState,
      RequestState? getPharmacyByIdState,
      RequestState? getHospitalByIdState,
      RequestState? getDoctorByIdState,
      RequestState? getRadiologyByIdState,
      RequestState? getLaboratoryByIdState,
      List<Product>? productList,
      List<Hospital>? hospitalsList,
      List<RadiologyModel>? radiologiesList,
      List<LaboratoryModel>? laboratoriesList,
      List<DoctorModel>? doctorList,
      List<DoctorModel>? nursesList,
      List<DoctorModel>? doctorClinicList,
      List<DoctorModel>? nursesClinicList,
      List<PharmacyModel>? pharmacyList,
      List<ClinicModel>? clinicList,
      GetPharmaciesParameters? getPharmaciesParameters,
      GetRadiologyParameters? getRadiologyParameters,
      GetLaboratoryParameters? getLaboratoryParameters,
      GetHospitalsParameters? getHospitalsParameters,
      GetClinicsParameters? getClinicsParameters,
      GetDoctorsParameters? getDoctorsParameters,
      GetNursesParameters? getNursesParameters,
      PharmacyModel? pharmacy,
      ClinicModel? clinic,
      DoctorModel? doctor,
        LaboratoryModel? laboratory,
        RadiologyModel? radiology,
      Hospital? hospital}) {
    return HealthcareState(
        productsState: productsState ?? this.productsState,
        healthcareState: healthcareState ?? this.healthcareState,
        doctorState: doctorState ?? this.doctorState,
        nurseState: nurseState ?? this.nurseState,
        clinicsState: clinicsState ?? this.clinicsState,
        pharmaciesState: pharmaciesState ?? this.pharmaciesState,
        laboratoriesState: laboratoriesState ?? this.laboratoriesState,
        radiologiesState: radiologiesState ?? this.radiologiesState,
        getRadiologyByIdState: getRadiologyByIdState ?? this.getRadiologyByIdState,
        getLaboratoryByIdState: getLaboratoryByIdState ?? this.getLaboratoryByIdState,
        productList: productList ?? this.productList,
        bookState: bookState ?? this.bookState,
        pharmacyList: pharmacyList ?? this.pharmacyList,
        clinicList: clinicList ?? this.clinicList,
        doctorList: doctorList ?? this.doctorList,
        nursesList: nursesList ?? this.nursesList,
        radiologiesList: radiologiesList ?? this.radiologiesList,
        laboratoriesList: laboratoriesList ?? this.laboratoriesList,
        doctorClinicList: doctorClinicList ?? this.doctorClinicList,
        nursesClinicList: nursesClinicList ?? this.nursesClinicList,
        saveItemState: saveItemState ?? this.saveItemState,
        reviewsState: reviewsState ?? this.reviewsState,
        healthcareType: healthcareType,
        getClinicByIdState: getClinicByIdState ?? this.getClinicByIdState,
        getDoctorByIdState: getDoctorByIdState ?? this.getDoctorByIdState,
        getHospitalByIdState: getHospitalByIdState ?? this.getHospitalByIdState,
        getPharmacyByIdState: getPharmacyByIdState ?? this.getPharmacyByIdState,
        getPharmaciesParameters:
            getPharmaciesParameters ?? this.getPharmaciesParameters,
        getClinicsParameters: getClinicsParameters ?? this.getClinicsParameters,
        getDoctorsParameters: getDoctorsParameters ?? this.getDoctorsParameters,
        getNursesParameters: getNursesParameters ?? this.getNursesParameters,
        getHospitalsParameters:
            getHospitalsParameters ?? this.getHospitalsParameters,
        getRadiologiesParameters:
            getRadiologyParameters ?? this.getRadiologiesParameters,
        getLaboratoriesParameters:
            getLaboratoryParameters ?? this.getLaboratoriesParameters,
        hospitalsList: hospitalsList ?? this.hospitalsList,
        hospitalsState: hospitalsState ?? this.hospitalsState,
        pharmacy: pharmacy ?? this.pharmacy,
        clinic: clinic ?? this.clinic,
        doctor: doctor ?? this.doctor,
        hospital: hospital ?? this.hospital,
        laboratory: laboratory ?? this.laboratory,
        radiology: radiology ?? this.radiology);
  }

  @override
  List<Object> get props => [
        productsState,
        healthcareState,
        productList,
        pharmacyList,
        clinicList,
        doctorState,
        doctorList,
        bookState,
        nursesList,
        laboratoriesState,
        radiologiesState,
        saveItemState,
    getRadiologyByIdState,
    getLaboratoryByIdState,
        healthcareType ?? HealthcareType.pharmacy,
        reviewsState,
        nurseState,
        getClinicByIdState,
        getPharmacyByIdState,
        getDoctorByIdState,
        getPharmaciesParameters,
        getClinicsParameters,
        getLaboratoriesParameters,
        getRadiologiesParameters,
        getDoctorsParameters,
        getNursesParameters,
        doctorClinicList,
        nursesClinicList,
        hospitalsState,
        hospitalsList,
        laboratoriesList,
        radiologiesList,
        getHospitalsParameters,
        getHospitalByIdState,
        pharmacy ?? "",
        clinic ?? "",
        hospital ?? "",
        doctor ?? "",
        laboratory ?? "",
        radiology ?? ""
      ];
}
