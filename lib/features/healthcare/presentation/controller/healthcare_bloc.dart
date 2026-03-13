import 'dart:async';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/features/healthcare/data/models/clinic_model.dart';
import 'package:super_app/features/healthcare/data/models/doctor_model.dart';
import 'package:super_app/features/healthcare/data/models/laboratory_model.dart';
import 'package:super_app/features/healthcare/domain/usecases/add_rate.dart';
import 'package:super_app/features/healthcare/domain/usecases/book_clinic.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_clinics_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_doctors_and_nurses.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_hospital_by_id_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_hospital_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_laboratory_by_id_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_laboratory_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_pharmacies_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_radiology_by_id_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_radiology_uc.dart';
import '../../../../app.dart';
import '../../../../core/params/params_model.dart';
import '../../../../core/utils/enums.dart';
import '../../../start/domain/usecases/get_business_by_id_uc.dart';
import '../../../trip/presentation/screens/trip_success_scr.dart';
import '../../data/models/hospital_model.dart';
import '../../data/models/pharmacy_model.dart';
import '../../data/models/product_model.dart';
import '../../data/models/radiology_model.dart';
import '../../domain/usecases/get_doctors.dart';
import '../../domain/usecases/get_healthcare.dart';
import '../../domain/usecases/get_laboratory_uc.dart';
import '../../domain/usecases/get_nurses.dart';
import '../../domain/usecases/get_products.dart';
import '../../domain/usecases/get_radiology_by_id_uc.dart';
import '../../domain/usecases/get_radiology_uc.dart';
import '../screens/rate_success_scr.dart';

part 'healthcare_event.dart';

part 'healthcare_state.dart';

class HealthcareBloc extends Bloc<HealthcareEvent, HealthcareState> {
  final GetHealthcareUc getHealthcareUc;
  final GetProductsUc getProductsUc;
  final GetDoctorsAndNursesUc getDoctorsAndNursesUc;
  final GetDoctorsUc getDoctorsUc;
  final GetNursesUc getNursesUc;
  final BookClinicUc bookClinicUc;
  final GetPharmaciesUc getPharmaciesUc;
  final GetClinicsUc getClinicsUc;
  final GetHospitalUc getHospitalUc;
  final GetRadiologyUc getRadiologyUc;
  final GetLaboratoryUc getLaboratoryUc;
  final GetHospitalByIdUc getHospitalByIdUc;
  final AddRateUc addRateUc;
  final GetBusinessByIdUc getBusinessByIdUc;
  final GetLaboratoryByIdUc getLaboratoryByIdUc;
  final GetRadiologyByIdUc getRadiologyByIdUc;

  HealthcareBloc(
      this.getHealthcareUc,
      this.getProductsUc,
      this.getDoctorsAndNursesUc,
      this.getPharmaciesUc,
      this.getNursesUc,
      this.getDoctorsUc,
      this.getClinicsUc,
      this.bookClinicUc,
      this.getHospitalUc,
      this.getLaboratoryUc,
      this.getRadiologyUc,
      this.addRateUc,
      this.getBusinessByIdUc,
      this.getHospitalByIdUc,
      this.getLaboratoryByIdUc,
      this.getRadiologyByIdUc)
      : super(HealthcareState()) {
    on<GetHealthcareItemsEvent>(_getHealthcare);
    on<GetProductsEvent>(_getProducts);
    on<GetDoctorsAndNursesEvent>(_getDoctorsAndNurses);
    on<BookClinicEvent>(_bookClinic);
    on<GetClinicsEvent>(_getClinics);
    on<GetHospitalsEvent>(_getHospitals);
    on<GetPharmaciesEvent>(_getPharmacies);
    on<AddReviewEvent>(_addReviewEvent);
    on<GetDoctorsEvent>(_getDoctors);
    on<GetNursesEvent>(_getNurses);
    on<GetPharmacyByIdEvent>(_getPharmacy);
    on<GetClinicByIdEvent>(_getClinic);
    on<GetHospitalByIdEvent>(_getHospital);
    on<GetDoctorByIdEvent>(_getDoctor);
    on<GetLaboratoriesEvent>(_getLaboratories);
    on<GetRadiologiesEvent>(_getRadiologies);
    on<GetRadiologyByIdEvent>(_getRadiologyById);
    on<GetLaboratoryByIdEvent>(_getLaboratoryById);
  }

  FutureOr<void> _getHealthcare(
      GetHealthcareItemsEvent event, Emitter<HealthcareState> emit) async {
    emit(state.copyWith(healthcareState: RequestState.loading));
    final result = await getHealthcareUc.call(event.getHealthcareParameters);
    result.fold(
        (l) => emit(state.copyWith(healthcareState: RequestState.error)), (r) {
      emit(state.copyWith(
          healthcareType: event.getHealthcareParameters.healthcareType,
          healthcareState: RequestState.loaded,
          pharmacyList: r.pharmacies,
          clinicList: r.clinics));
    });
  }

  FutureOr<void> _getPharmacies(
      GetPharmaciesEvent event, Emitter<HealthcareState> emit) async {
    emit(state.copyWith(
        pharmaciesState: RequestState.loading,
        healthcareState:event.getPharmaciesParameters.paramsModel.page==1?
        RequestState.loading:null,
        healthcareType: event.getPharmaciesParameters.isFilterType != null
            ? event.getPharmaciesParameters.isFilterType!
                ? HealthcareType.pharmacy
                : null
            : null,
        pharmacyList: event.getPharmaciesParameters.paramsModel.page == 1
            ? []
            : state.pharmacyList,
        getPharmaciesParameters: event.getPharmaciesParameters));
    final result = await getPharmaciesUc.call(event.getPharmaciesParameters);
    result.fold(
        (l) => emit(state.copyWith(pharmaciesState: RequestState.error)), (r) {

      List<PharmacyModel> pharmacyList = List.from(state.pharmacyList);

      // update list
      pharmacyList.addAll(r.$1);

      //update params
      GetPharmaciesParameters getPharmParamters = event.getPharmaciesParameters;
      getPharmParamters = getPharmParamters.copyWith(
          paramsModel: ParamsModel(
              isEnd: r.$2,
              maxDistance: state.getPharmaciesParameters.paramsModel.maxDistance,
              cityID: state.getPharmaciesParameters.paramsModel.cityID,
              page: state.getPharmaciesParameters.paramsModel.page! + 1,
              rowCount: null));

      emit(state.copyWith(
          pharmaciesState: RequestState.loaded,
          healthcareState: RequestState.loaded,
          pharmacyList: pharmacyList,
          getPharmaciesParameters: getPharmParamters,
          healthcareType: event.getPharmaciesParameters.isFilterType != null
              ? event.getPharmaciesParameters.isFilterType!
                  ? HealthcareType.pharmacy
                  : null
              : null));
    });
  }

  FutureOr<void>   _getHospital(
      GetHospitalByIdEvent event, Emitter<HealthcareState> emit) async {
    emit(state.copyWith(
      getHospitalByIdState: RequestState.loading,
      hospital: state.hospital,

        healthcareType: state.healthcareType
    ));
    final result = await getHospitalByIdUc.call(event.getHospitalParameters);
    result.fold((l) => emit(state.copyWith(getHospitalByIdState: RequestState.error,
        healthcareType: state.healthcareType)),
            (r) {
              emit(state.copyWith(
                getHospitalByIdState: RequestState.loaded,
                hospital: r,
                healthcareType: state.healthcareType
              ));
        });
  }

  FutureOr<void>   _getRadiologyById(
      GetRadiologyByIdEvent event, Emitter<HealthcareState> emit) async {
    emit(state.copyWith(
      getRadiologyByIdState: RequestState.loading,
      radiology: state.radiology,

        healthcareType: state.healthcareType
    ));
    final result = await getRadiologyByIdUc.call(event.getRadiologyByIdParameters);
    result.fold((l) => emit(state.copyWith(getRadiologyByIdState: RequestState.error,
        healthcareType: state.healthcareType)),
            (r) {
              emit(state.copyWith(
                getRadiologyByIdState: RequestState.loaded,
                radiology: r,
                healthcareType: state.healthcareType
              ));
        });
  }
  FutureOr<void>   _getLaboratoryById(
      GetLaboratoryByIdEvent event, Emitter<HealthcareState> emit) async {
    emit(state.copyWith(
      getLaboratoryByIdState: RequestState.loading,
      laboratory: state.laboratory,

        healthcareType: state.healthcareType
    ));
    final result = await getLaboratoryByIdUc.call(event.getLaboratoryByIdParameters);
    result.fold((l) => emit(state.copyWith(getLaboratoryByIdState: RequestState.error,
        healthcareType: state.healthcareType)),
            (r) {
              emit(state.copyWith(
                getLaboratoryByIdState: RequestState.loaded,
                laboratory: r,
                healthcareType: state.healthcareType
              ));
        });
  }

  FutureOr<void> _getHospitals(
      GetHospitalsEvent event, Emitter<HealthcareState> emit) async {
    emit(state.copyWith(
      hospitalsState: RequestState.loading,
      hospitalsList: event.getHospitalsParameters.paramsModel.page == 1
          ? []
          : state.hospitalsList,
      getHospitalsParameters: event.getHospitalsParameters,
      healthcareType: event.getHospitalsParameters.isFilterType != null
          ? event.getHospitalsParameters.isFilterType!
              ? HealthcareType.hospital
              : null
          : null,
    ));
    final result = await getHospitalUc.call(event.getHospitalsParameters);
    result.fold((l) => emit(state.copyWith(hospitalsState: RequestState.error)),
        (r) {
      List<Hospital> hospitalList = List.from(state.hospitalsList);

      // update list
      hospitalList.addAll(r.$1);

      //update params
      GetHospitalsParameters getHospitalsParameters = event.getHospitalsParameters;
      getHospitalsParameters = getHospitalsParameters.copyWith(
          paramsModel: ParamsModel(
              isEnd: r.$2,
              cityID: state.getPharmaciesParameters.paramsModel.cityID,
              page: state.getHospitalsParameters.paramsModel.page! + 1,
              rowCount: null));

      emit(state.copyWith(
          hospitalsState: RequestState.loaded,
          hospitalsList: hospitalList,
          getHospitalsParameters: getHospitalsParameters,
          healthcareType: event.getHospitalsParameters.isFilterType != null
              ? event.getHospitalsParameters.isFilterType!
                  ? HealthcareType.hospital
                  : null
              : null));
    });
  }

  FutureOr<void> _getLaboratories(
      GetLaboratoriesEvent event, Emitter<HealthcareState> emit) async {
    emit(state.copyWith(
      laboratoriesState: RequestState.loading,
      laboratoriesList: event.getLaboratoryParameters.paramsModel.page == 1
          ? []
          : state.laboratoriesList,
      getLaboratoryParameters: event.getLaboratoryParameters,
      healthcareType: event.getLaboratoryParameters.isFilterType != null
          ? event.getLaboratoryParameters.isFilterType!
              ? HealthcareType.laboratory
              : null
          : null,
    ));
    final result = await getLaboratoryUc.call(event.getLaboratoryParameters);
    result.fold((l) => emit(state.copyWith(laboratoriesState: RequestState.error)),
        (r) {
      List<LaboratoryModel> laboratoryList = List.from(state.laboratoriesList);

      laboratoryList.addAll(r.$1);

      GetLaboratoryParameters getLaboratoryParameters = event.getLaboratoryParameters;
      getLaboratoryParameters = getLaboratoryParameters.copyWith(
          paramsModel: ParamsModel(
              isEnd: r.$2,
              cityID: state.getLaboratoriesParameters.paramsModel.cityID,
              page: state.getLaboratoriesParameters.paramsModel.page! + 1,
              rowCount: null));

      emit(state.copyWith(
          laboratoriesState: RequestState.loaded,
          laboratoriesList: laboratoryList,
          getLaboratoryParameters: getLaboratoryParameters,
          healthcareType: event.getLaboratoryParameters.isFilterType != null
              ? event.getLaboratoryParameters.isFilterType!
                  ? HealthcareType.laboratory
                  : null
              : null));
    });
  }
  FutureOr<void> _getRadiologies(
      GetRadiologiesEvent event, Emitter<HealthcareState> emit) async {
    emit(state.copyWith(
      radiologiesState: RequestState.loading,
      radiologiesList: event.getRadiologyParameters.paramsModel.page == 1
          ? []
          : state.radiologiesList,
      getRadiologyParameters: event.getRadiologyParameters,
      healthcareType: event.getRadiologyParameters.isFilterType != null
          ? event.getRadiologyParameters.isFilterType!
              ? HealthcareType.radiology
              : null
          : null,
    ));
    final result = await getRadiologyUc.call(event.getRadiologyParameters);
    result.fold((l) => emit(state.copyWith(radiologiesState: RequestState.error)),
        (r) {
      List<RadiologyModel> radiologyList = List.from(state.radiologiesList);

      // update list
      radiologyList.addAll(r.$1);

      //update params
      GetRadiologyParameters getRadiologyParameters = event.getRadiologyParameters;
      getRadiologyParameters = getRadiologyParameters.copyWith(
          paramsModel: ParamsModel(
              isEnd: r.$2,
              cityID: state.getRadiologiesParameters.paramsModel.cityID,
              page: state.getRadiologiesParameters.paramsModel.page! + 1,
              rowCount: null));

      emit(state.copyWith(
          radiologiesState: RequestState.loaded,
          radiologiesList: radiologyList,
          getRadiologyParameters: getRadiologyParameters,
          healthcareType: event.getRadiologyParameters.isFilterType != null
              ? event.getRadiologyParameters.isFilterType!
                  ? HealthcareType.radiology
                  : null
              : null));
    });
  }


  FutureOr<void> _getClinics(
      GetClinicsEvent event, Emitter<HealthcareState> emit) async {
    emit(state.copyWith(
      clinicsState: RequestState.loading,
      clinicList: event.getClinicsParameters.paramsModel.page == 1
          ? []
          : state.clinicList,
      getClinicsParameters: event.getClinicsParameters,
      healthcareType: event.getClinicsParameters.isFilterType != null
          ? event.getClinicsParameters.isFilterType!
              ? HealthcareType.clinic
              : null
          : null,
    ));
    final result = await getClinicsUc.call(event.getClinicsParameters);
    result.fold((l) => emit(state.copyWith(clinicsState: RequestState.error)),
        (r) {
      List<ClinicModel> clinicList = List.from(state.clinicList);

      // update list
      clinicList.addAll(r.$1);

      //update params
      GetClinicsParameters getClinicsParameters = event.getClinicsParameters;
      getClinicsParameters = getClinicsParameters.copyWith(
          paramsModel: ParamsModel(
              isEnd: r.$2,
              maxDistance: state.getClinicsParameters.paramsModel.maxDistance,
              cityID: state.getClinicsParameters.paramsModel.cityID,
              page: state.getClinicsParameters.paramsModel.page! + 1,
              rowCount: null));

      emit(state.copyWith(
          clinicsState: RequestState.loaded,
          clinicList: clinicList,
          getClinicsParameters: getClinicsParameters,

          healthcareType: event.getClinicsParameters.isFilterType != null
              ? event.getClinicsParameters.isFilterType!
                  ? HealthcareType.clinic
                  : null
              : null));
    });
  }

  FutureOr<void> _getDoctorsAndNurses(
      GetDoctorsAndNursesEvent event, Emitter<HealthcareState> emit) async {
    emit(state.copyWith(
      doctorState: RequestState.loading,
      healthcareState: RequestState.loading,

        doctorClinicList: [],
        nursesClinicList: [],
        healthcareType: state.healthcareType
    ));
    final result =
        await getDoctorsAndNursesUc.call(event.getDoctorsAndNursesParameters);
    result.fold(
        (l) => emit(state.copyWith(
            doctorState: RequestState.error,
            healthcareState: RequestState.loaded)), (r) {
      emit(state.copyWith(
          doctorState: RequestState.loaded,
          healthcareState: RequestState.loaded,

          healthcareType: state.healthcareType,
          doctorClinicList: r.where((e) => e.type == "doctor").toList(),
          nursesClinicList: r.where((e) => e.type == "nurse").toList()));
    });
  }

  FutureOr<void> _getDoctors(
      GetDoctorsEvent event, Emitter<HealthcareState> emit) async {
    emit(state.copyWith(
        doctorState: RequestState.loading,
        doctorList: event.getDoctorsParameters.paramsModel.page == 1
            ? []
            : state.doctorList,
        getDoctorsParameters: event.getDoctorsParameters,
        healthcareType: event.getDoctorsParameters.isFilterType != null
            ? event.getDoctorsParameters.isFilterType!
                ? HealthcareType.doctor
                : null
            : null));
    final result = await getDoctorsUc.call(event.getDoctorsParameters);
    result.fold(
        (l) => emit(state.copyWith(
              doctorState: RequestState.error,
            )), (r) {
      List<DoctorModel> doctorList = List.from(state.doctorList);
      // update list
      doctorList.addAll(r.$1);
      //update params
      GetDoctorsParameters getDoctorsParameters = event.getDoctorsParameters;
      getDoctorsParameters = getDoctorsParameters.copyWith(
          paramsModel: ParamsModel(
              isEnd: r.$2,
              maxDistance: state.getDoctorsParameters.paramsModel.maxDistance,
              cityID: state.getDoctorsParameters.paramsModel.cityID,
              page: state.getDoctorsParameters.paramsModel.page! + 1,
              rowCount: null));
      emit(state.copyWith(
          doctorState: RequestState.loaded,
          doctorList: doctorList,
          getDoctorsParameters: getDoctorsParameters,
          healthcareType: event.getDoctorsParameters.isFilterType != null
              ? event.getDoctorsParameters.isFilterType!
                  ? HealthcareType.doctor
                  : null
              : null));
    });
  }

  FutureOr<void> _getNurses(
      GetNursesEvent event, Emitter<HealthcareState> emit) async {
    emit(state.copyWith(
        nurseState: RequestState.loading,
        nursesList: event.getNursesParameters.paramsModel.page == 1
            ? []
            : state.nursesList,
        getNursesParameters: event.getNursesParameters,
        healthcareType: event.getNursesParameters.isFilterType != null
            ? event.getNursesParameters.isFilterType!
                ? HealthcareType.nurse
                : null
            : null));
    final result = await getNursesUc.call(event.getNursesParameters);
    result.fold(
        (l) => emit(state.copyWith(
              doctorState: RequestState.error,
            )), (r) {
      List<DoctorModel> nursesList = List.from(state.nursesList);
      // update list
      nursesList.addAll(r.$1);
      //update params
      GetNursesParameters getNursesParameters = event.getNursesParameters;
      getNursesParameters = getNursesParameters.copyWith(
          paramsModel: ParamsModel(
              isEnd: r.$2,
              maxDistance: state.getNursesParameters.paramsModel.maxDistance,
              cityID: state.getNursesParameters.paramsModel.cityID,
              page: state.getNursesParameters.paramsModel.page! + 1,
              rowCount: null));

      emit(state.copyWith(
          nurseState: RequestState.loaded,
          nursesList: nursesList,
          getNursesParameters: getNursesParameters,
          healthcareType: event.getNursesParameters.isFilterType != null
              ? event.getNursesParameters.isFilterType!
                  ? HealthcareType.nurse
                  : null
              : null));
    });
  }

  FutureOr<void> _getProducts(
      GetProductsEvent event, Emitter<HealthcareState> emit) async {
    emit(state.copyWith(productsState: RequestState.loading,
        productList: [],
        healthcareType: state.healthcareType));
    final result = await getProductsUc.call(event.getProductsParameters);
    result.fold((l) => emit(state.copyWith(productsState: RequestState.error,
        healthcareType: state.healthcareType)),
        (r) {
      emit(state.copyWith(
        productsState: RequestState.loaded,
        productList: r,
          healthcareType: state.healthcareType
      ));
    });
  }

  FutureOr<void> _bookClinic(
      BookClinicEvent event, Emitter<HealthcareState> emit) async {
    emit(state.copyWith(
        healthcareState: RequestState.loading,
        bookState: RequestState.loading));
    final result = await bookClinicUc.call(event.bookClinicParameters);
    result.fold(
        (l) => emit(state.copyWith(
            healthcareState: RequestState.error,
            bookState: RequestState.error)), (r) {
      Navigator.of(event.bookClinicParameters.context).push(MaterialPageRoute(
        builder: (context) {
          return TripSuccessScr();
        },
      ));
      emit(state.copyWith(
        healthcareState: RequestState.loaded,
        bookState: RequestState.loaded,
      ));
    });
  }

  FutureOr<void> _addReviewEvent(
      AddReviewEvent event, Emitter<HealthcareState> emit) async {
    emit(state.copyWith(
      reviewsState: RequestState.loading,

    ));
    final result = await addRateUc.call(event.addRateParameters);
    result.fold(
        (l) => emit(state.copyWith(
              reviewsState: RequestState.error,
            )), (r) {

      emit(state.copyWith(
          reviewsState: RequestState.loaded));
    });
  }

  FutureOr<void> _getPharmacy(
      GetPharmacyByIdEvent event, Emitter<HealthcareState> emit) async {
    emit(state.copyWith(
      getPharmacyByIdState: RequestState.loading,
        productList: null,
        productsState: RequestState.loading,
        healthcareType: state.healthcareType
    ));
    final result =
        await getBusinessByIdUc.call(event.getBusinessByIdParameters);
    result.fold(
        (l) => emit(state.copyWith(getPharmacyByIdState: RequestState.error,
            healthcareType: state.healthcareType)),
        (r) {
      add(GetProductsEvent(
          getProductsParameters:
              GetProductsParameters(businessId: r.pharmacy!.id)));
      emit(state.copyWith(
          getPharmacyByIdState: RequestState.loaded, pharmacy: r.pharmacy,
          healthcareType: state.healthcareType,        reviewsState: RequestState.error,));
    });
  }

  FutureOr<void> _getClinic(
      GetClinicByIdEvent event, Emitter<HealthcareState> emit) async {
    emit(state.copyWith(getClinicByIdState: RequestState.loading,
        healthcareType: state.healthcareType));
    final result =
        await getBusinessByIdUc.call(event.getBusinessByIdParameters);
    result.fold(
        (l) => emit(state.copyWith(getClinicByIdState: RequestState.error,
            healthcareType: state.healthcareType)),
        (r) {
      add(GetDoctorsAndNursesEvent(
          getDoctorsAndNursesParameters:
              GetDoctorsAndNursesParameters(businessId: r.clinic!.id)));
      emit(state.copyWith(
          getClinicByIdState: RequestState.loaded, clinic: r.clinic,
          healthcareType: state.healthcareType,        reviewsState: RequestState.error,));
    });
  }

  FutureOr<void> _getDoctor(
      GetDoctorByIdEvent event, Emitter<HealthcareState> emit) async {
    emit(state.copyWith(getDoctorByIdState: RequestState.loading,
        healthcareType: state.healthcareType));
    final result =
        await getBusinessByIdUc.call(event.getBusinessByIdParameters);
    result.fold(
        (l) => emit(state.copyWith(getDoctorByIdState: RequestState.error,
            healthcareType: state.healthcareType)),
        (r) {

      emit(state.copyWith(
          getDoctorByIdState: RequestState.loaded, doctor: r.doctor,
          healthcareType: state.healthcareType,        reviewsState: RequestState.error,));
    });
  }
}
