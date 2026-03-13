import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/healthcare/data/models/clinic_model.dart';
import 'package:super_app/features/healthcare/data/models/doctor_model.dart';
import 'package:super_app/features/healthcare/data/models/heaalthcare_model.dart';
import 'package:super_app/features/healthcare/data/models/hospital_model.dart';
import 'package:super_app/features/healthcare/data/models/laboratory_model.dart';
import 'package:super_app/features/healthcare/data/models/radiology_model.dart';
import 'package:super_app/features/healthcare/domain/usecases/add_rate.dart';
import 'package:super_app/features/healthcare/domain/usecases/book_clinic.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_clinics_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_doctors_and_nurses.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_hospital_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_laboratory_by_id_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_laboratory_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_nurses.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_radiology_by_id_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_radiology_uc.dart';
import '../../../../app.dart';
import '../../../../core/network/error/error_message_model.dart';
import '../../../../core/network/error/exception.dart';
import '../../../../core/network/network_http.dart';
import '../../../../core/utils/app_api.dart';
import '../../../../generated/l10n.dart';
import '../../../home/presentation/widgets/get_location.dart';
import '../../../trip/presentation/screens/trip_success_scr.dart';
import '../../domain/usecases/get_doctors.dart';
import '../../domain/usecases/get_healthcare.dart';
import '../../domain/usecases/get_hospital_by_id_uc.dart';
import '../../domain/usecases/get_pharmacies_uc.dart';
import '../../domain/usecases/get_products.dart';
import '../models/pharmacy_model.dart';
import '../models/product_model.dart';

abstract class BaseHealthcareRemoteDataSource {
  Future<HealthcareModel> getHealthcare(GetHealthcareParameters parameters);

  Future<(List<PharmacyModel>, bool)> getPharmacies(
      GetPharmaciesParameters parameters);

  Future<(List<ClinicModel>, bool)> getClinics(GetClinicsParameters parameters);

  Future<List<Product>> getProducts(GetProductsParameters parameters);

  Future<List<DoctorModel>> getDoctorsAndNurses(
      GetDoctorsAndNursesParameters parameters);

  Future<(List<DoctorModel>, bool)> getNurses(GetNursesParameters parameters);

  Future<(List<DoctorModel>, bool)> getDoctors(GetDoctorsParameters parameters);

  Future<(List<Hospital>, bool)> getHospitals(
      GetHospitalsParameters parameters);

  Future<Hospital> getHospital(GetHospitalParameters parameters);

  Future<void> bookClinic(BookClinicParameters parameters);

  Future<void> addReview(AddRateParameters parameters);

  Future<(List<RadiologyModel>, bool)> getRadiologies(
      GetRadiologyParameters parameters);

  Future<(List<LaboratoryModel>, bool)> getLaboratories(
      GetLaboratoryParameters parameters);

  Future<RadiologyModel> getRadiology(GetRadiologyByIdParameters parameters);

  Future<LaboratoryModel> getLaboratory(GetLaboratoryByIdParameters parameters);


}

class HealthCareRemoteDataSource extends BaseHealthcareRemoteDataSource {
  @override
  Future<HealthcareModel> getHealthcare(
      GetHealthcareParameters parameters) async {
    String lat = "";
    String lng = "";
    Position? pos = await getCurrentLocation();
    if (pos != null) {
      print("LAT: ${pos.latitude}");
      print("LNG: ${pos.longitude}");
      lat = pos.latitude.toString();
      lng = pos.longitude.toString();
    }
    try {
      Map<String, String> params = parameters.toMap();
      lat != "" && lng != "" ? params.addAll({"lat": lat, "lng": lng}) : null;
      final String response = await NetworkHttp(
              api: AppApi.getHealthcareResults, isAuth: false, params: params)
          .getData();
      var decoded = jsonDecode(response);
      List data = (decoded['data']['businesses'] as List);
      /*while(decoded['data']['next_page_url']!=null){
        final String response = await NetworkHttp(
            api: decoded['data']['next_page_url'],
            isAuth: false,
            params:  parameters.toMap() )
            .getData();
         decoded = jsonDecode(response);
         data.addAll(decoded['data']['businesses'] as List);
      }*/
      HealthcareModel healthcareModel = HealthcareModel(
          pharmacies: data
              .where((e) => e['type'] == "pharmacy")
              .map((e) => PharmacyModel.fromJson(e))
              .toList(),
          clinics: data
              .where((e) => e['type'] == "clinic")
              .map((e) => ClinicModel.fromJson(e))
              .toList());
      return healthcareModel;
    } catch (e, stacktrace) {
      if (e is ServerException) rethrow;
      try {
        final errorJson = jsonDecode(e.toString());

        throw ServerException(ErrorMessageModel.fromJson(errorJson));
      } catch (_) {
        throw ServerException(
          ErrorMessageModel(statusMessage: ''),
        );
      }
    }
  }

  @override
  Future<(List<PharmacyModel>, bool)> getPharmacies(
      GetPharmaciesParameters parameters) async {
    print("search ............");
    try {
      String lat = "";
      String lng = "";
      Position? pos = await getCurrentLocation();
      print(pos);
      if (pos != null) {
        print("LAT: ${pos.latitude}");
        print("LNG: ${pos.longitude}");
        lat = pos.latitude.toString();
        lng = pos.longitude.toString();
      }
      Map<String, String> params = parameters.toMap();
      lat != "" && lng != "" ? params.addAll({"lat": lat, "lng": lng}) : null;
      print(params);
      final String response = await NetworkHttp(
              api: AppApi.getHealthcareResults, isAuth: false, params: params)
          .getData();
      var decoded = jsonDecode(response);
      List data = (decoded['data']['businesses'] as List);
      List<PharmacyModel> pharmacyList =
          data.map((e) => PharmacyModel.fromJson(e)).toList();
      return (
        pharmacyList,
        (decoded['data']['last_page'] as int) <=
            (decoded['data']['current_page'] as int)
      );
    } catch (e, stacktrace) {
      if (e is ServerException) rethrow;
      try {
        final errorJson = jsonDecode(e.toString());

        throw ServerException(ErrorMessageModel.fromJson(errorJson));
      } catch (_) {
        throw ServerException(
          ErrorMessageModel(statusMessage: jsonDecode(e.toString())),
        );
      }
    }
  }

  @override
  Future<(List<ClinicModel>, bool)> getClinics(
      GetClinicsParameters parameters) async {
    String lat = "";
    String lng = "";
    Position? pos = await getCurrentLocation();
    if (pos != null) {
      print("LAT: ${pos.latitude}");
      print("LNG: ${pos.longitude}");
      lat = pos.latitude.toString();
      lng = pos.longitude.toString();
    }
    try {
      Map<String, String> params = parameters.toMap();
      lat != "" && lng != "" ? params.addAll({"lat": lat, "lng": lng}) : null;
      print(params);
      final String response = await NetworkHttp(
              api: AppApi.getHealthcareResults, isAuth: false, params: params)
          .getData();
      var decoded = jsonDecode(response);
      List data = (decoded['data']['businesses'] as List);
      List<ClinicModel> clinicList =
          data.map((e) => ClinicModel.fromJson(e)).toList();

      return (
        clinicList,
        (decoded['data']['last_page'] as int) <=
            (decoded['data']['current_page'] as int)
      );
    } catch (e, stacktrace) {
      if (e is ServerException) rethrow;
      try {
        final errorJson = jsonDecode(e.toString());

        throw ServerException(ErrorMessageModel.fromJson(errorJson));
      } catch (_) {
        throw ServerException(
          ErrorMessageModel(statusMessage: jsonDecode(e.toString())),
        );
      }
    }
  }

  @override
  Future<Hospital> getHospital(GetHospitalParameters parameters) async {
    print(AppApi.getHospital + parameters.hospitalId);
    try {
      final String response = await NetworkHttp(
              api: AppApi.getHospital + parameters.hospitalId, isAuth: false)
          .postData();
      var decoded = jsonDecode(response);
      print(decoded);
      Hospital hospital = Hospital.fromJson(decoded['data']);
      return hospital;
    } catch (e, stacktrace) {
      print(e);
      if (e is ServerException) rethrow;
      try {
        final errorJson = jsonDecode(e.toString());

        throw ServerException(ErrorMessageModel.fromJson(errorJson));
      } catch (_) {
        throw ServerException(
          ErrorMessageModel(statusMessage: jsonDecode(e.toString())),
        );
      }
    }
  }

  @override
  Future<LaboratoryModel> getLaboratory(GetLaboratoryByIdParameters parameters) async {

    try {
      final String response = await NetworkHttp(
              api: AppApi.getLaboratory + parameters.laboratoryId, isAuth: false)
          .getData();
      var decoded = jsonDecode(response);
      print(decoded);
      LaboratoryModel laboratory = LaboratoryModel.fromJson(decoded['data']);
      return laboratory;
    } catch (e, stacktrace) {
      print(e);
      if (e is ServerException) rethrow;
      try {
        final errorJson = jsonDecode(e.toString());

        throw ServerException(ErrorMessageModel.fromJson(errorJson));
      } catch (_) {
        throw ServerException(
          ErrorMessageModel(statusMessage: jsonDecode(e.toString())),
        );
      }
    }
  }

  @override
  Future<RadiologyModel> getRadiology(GetRadiologyByIdParameters parameters) async {

    try {
      final String response = await NetworkHttp(
              api: AppApi.getRadiology + parameters.radiologyId, isAuth: false)
          .postData();
      var decoded = jsonDecode(response);
      print(decoded);
      RadiologyModel radiology = RadiologyModel.fromJson(decoded['data']);
      return radiology;
    } catch (e, stacktrace) {
      print(e);
      if (e is ServerException) rethrow;
      try {
        final errorJson = jsonDecode(e.toString());

        throw ServerException(ErrorMessageModel.fromJson(errorJson));
      } catch (_) {
        throw ServerException(
          ErrorMessageModel(statusMessage: jsonDecode(e.toString())),
        );
      }
    }
  }

  @override
  Future<(List<Hospital>, bool)> getHospitals(
      GetHospitalsParameters parameters) async {
    String lat = "";
    String lng = "";
    Position? pos = await getCurrentLocation();
    if (pos != null) {
      print("LAT: ${pos.latitude}");
      print("LNG: ${pos.longitude}");
      lat = pos.latitude.toString();
      lng = pos.longitude.toString();
    }
    try {
      Map<String, String> params = parameters.toMap();
      lat != "" && lng != "" ? params.addAll({"lat": lat, "lng": lng}) : null;
      final String response = await NetworkHttp(
              api: AppApi.getHospitalsResults, isAuth: false, params: params)
          .getData();
      var decoded = jsonDecode(response);
      List data = (decoded['data'] as List);
      print(data);
      List<Hospital> hospitalList =
          data.map((e) => Hospital.fromJson(e)).toList();

      return (
        hospitalList,
        (decoded['pagination']['last_page'] as int) <=
            (decoded['pagination']['current_page'] as int)
      );
    } catch (e, stacktrace) {
      if (e is ServerException) rethrow;
      try {
        final errorJson = jsonDecode(e.toString());

        throw ServerException(ErrorMessageModel.fromJson(errorJson));
      } catch (_) {
        throw ServerException(
          ErrorMessageModel(statusMessage: jsonDecode(e.toString())),
        );
      }
    }
  }

  @override
  Future<(List<RadiologyModel>, bool)> getRadiologies(
      GetRadiologyParameters parameters) async {
    String lat = "";
    String lng = "";
    Position? pos = await getCurrentLocation();
    if (pos != null) {
      print("LAT: ${pos.latitude}");
      print("LNG: ${pos.longitude}");
      lat = pos.latitude.toString();
      lng = pos.longitude.toString();
    }
    try {
      Map<String, String> params = parameters.toMap();
      lat != "" && lng != "" ? params.addAll({"lat": lat, "lng": lng}) : null;
      final String response = await NetworkHttp(
              api: AppApi.getRadiologies, isAuth: false, params: params)
          .getData();
      dynamic decoded;
      try {
        decoded = jsonDecode(response);
      } catch (err) {
        throw ServerException(
          ErrorMessageModel(statusMessage: response),
        );
      }

      List data = (decoded['data'] as List);
      print(data);
      List<RadiologyModel> radiologyList =
          data.map((e) => RadiologyModel.fromJson(e)).toList();
      print("ok");

      return (
        radiologyList,
        (decoded['pagination']['last_page'] as int) <=
            (decoded['pagination']['current_page'] as int)
      );
    } catch (e, stacktrace) {
      if (e is ServerException) rethrow;
      try {
        final errorJson = jsonDecode(e.toString());

        throw ServerException(ErrorMessageModel.fromJson(errorJson));
      } catch (_) {
        throw ServerException(
          ErrorMessageModel(statusMessage: e.toString()),
        );
      }
    }
  }
  @override
  Future<(List<LaboratoryModel>, bool)> getLaboratories(
      GetLaboratoryParameters parameters) async {
    String lat = "";
    String lng = "";
    Position? pos = await getCurrentLocation();
    if (pos != null) {
      print("LAT: ${pos.latitude}");
      print("LNG: ${pos.longitude}");
      lat = pos.latitude.toString();
      lng = pos.longitude.toString();
    }
    try {
      Map<String, String> params = parameters.toMap();
      lat != "" && lng != "" ? params.addAll({"lat": lat, "lng": lng}) : null;
      final String response = await NetworkHttp(
              api: AppApi.getLaboratories, isAuth: false, params: params)
          .getData();
      var decoded = jsonDecode(response);
      List data = (decoded['data']['laboratories'] as List);
      print(data);
      List<LaboratoryModel> laboratoryList =
          data.map((e) => LaboratoryModel.fromJson(e)).toList();
    print("ok");
    print(decoded['data']['last_page'] );
    print(decoded['data']['current_page'] );
      return (
        laboratoryList,
        (decoded['data']['last_page'] as int) <=
            (decoded['data']['current_page'] as int)
      );
    } catch (e, stacktrace) {
      if (e is ServerException) rethrow;
      try {
        final errorJson = jsonDecode(e.toString());

        throw ServerException(ErrorMessageModel.fromJson(errorJson));
      } catch (_) {
        throw ServerException(
          ErrorMessageModel(statusMessage: jsonDecode(e.toString())),
        );
      }
    }
  }

  @override
  Future<List<Product>> getProducts(GetProductsParameters parameters) async {
    try {
      final String response = await NetworkHttp(
              api: AppApi.getProductsResults,
              isAuth: false,
              map: parameters.toFileds())
          .postMultiData();
      final decoded = jsonDecode(response);
      List<Product> products = (decoded['data']['products'] as List)
          .map((e) => Product.fromJson(e))
          .toList();
      return products;
    } catch (e, stacktrace) {
      if (e is ServerException) rethrow;
      try {
        final errorJson = jsonDecode(e.toString());

        throw ServerException(ErrorMessageModel.fromJson(errorJson));
      } catch (_) {
        throw ServerException(
          ErrorMessageModel(statusMessage: jsonDecode(e.toString())),
        );
      }
    }
  }

  @override
  Future<List<DoctorModel>> getDoctorsAndNurses(
      GetDoctorsAndNursesParameters parameters) async {
    try {
      final String response = await NetworkHttp(
              api: "${AppApi.getDoctorsResults}",
              params: parameters.toMap(),
              isAuth: false)
          .getData();
      final decoded = jsonDecode(response);

      List<DoctorModel> doctors = (decoded['data']['doctors'] as List)
          .map((e) => DoctorModel.fromJson(e))
          .toList();
      return doctors;
    } catch (e, stacktrace) {
      if (e is ServerException) rethrow;
      try {
        final errorJson = jsonDecode(e.toString());

        throw ServerException(ErrorMessageModel.fromJson(errorJson));
      } catch (_) {
        throw ServerException(
          ErrorMessageModel(statusMessage: jsonDecode(e.toString())['message']),
        );
      }
    }
  }

  @override
  Future<(List<DoctorModel>, bool)> getDoctors(
      GetDoctorsParameters parameters) async {
    String lat = "";
    String lng = "";
    Position? pos = await getCurrentLocation();
    if (pos != null) {
      print("LAT: ${pos.latitude}");
      print("LNG: ${pos.longitude}");
      lat = pos.latitude.toString();
      lng = pos.longitude.toString();
    }
    try {
      Map<String, String> params = parameters.toMap();
      lat != "" && lng != "" ? params.addAll({"lat": lat, "lng": lng}) : null;
      final String response = await NetworkHttp(
              api: "${AppApi.getDoctorsResults}", params: params, isAuth: false)
          .getData();
      final decoded = jsonDecode(response);

      List<DoctorModel> doctors = (decoded['data']['doctors'] as List)
          .map((e) => DoctorModel.fromJson(e))
          .toList();
      return (
        doctors,
        (decoded['data']['last_page'] as int) <=
            (decoded['data']['current_page'] as int)
      );
    } catch (e, stacktrace) {
      if (e is ServerException) rethrow;
      try {
        final errorJson = jsonDecode(e.toString());

        throw ServerException(ErrorMessageModel.fromJson(errorJson));
      } catch (_) {
        throw ServerException(
          ErrorMessageModel(statusMessage: jsonDecode(e.toString())['message']),
        );
      }
    }
  }

  @override
  Future<(List<DoctorModel>, bool)> getNurses(
      GetNursesParameters parameters) async {
    String lat = "";
    String lng = "";
    Position? pos = await getCurrentLocation();
    if (pos != null) {
      print("LAT: ${pos.latitude}");
      print("LNG: ${pos.longitude}");
      lat = pos.latitude.toString();
      lng = pos.longitude.toString();
    }
    try {
      Map<String, String> params = parameters.toMap();
      lat != "" && lng != "" ? params.addAll({"lat": lat, "lng": lng}) : null;
      final String response = await NetworkHttp(
              api: "${AppApi.getDoctorsResults}", params: params, isAuth: false)
          .getData();
      final decoded = jsonDecode(response);
      List<DoctorModel> doctors = (decoded['data']['doctors'] as List)
          .map((e) => DoctorModel.fromJson(e))
          .toList();
      return (
        doctors,
        (decoded['data']['last_page'] as int) <=
            (decoded['data']['current_page'] as int)
      );
    } catch (e, stacktrace) {
      if (e is ServerException) rethrow;
      try {
        final errorJson = jsonDecode(e.toString());

        throw ServerException(ErrorMessageModel.fromJson(errorJson));
      } catch (_) {
        throw ServerException(
          ErrorMessageModel(statusMessage: jsonDecode(e.toString())['message']),
        );
      }
    }
  }

  @override
  Future<void> bookClinic(BookClinicParameters parameters) async {
    try {
      final String response = await NetworkHttp(
              api: AppApi.bookClinic, isAuth: true, map: parameters.toFields())
          .postMultiData();
      final decoded = jsonDecode(response);

      // App.snackBar(body: 'appointment booked successfully', isSucess: true);
    } catch (e, stacktrace) {
      if (e is ServerException) rethrow;
      try {
        final errorJson = jsonDecode(e.toString());

        throw ServerException(ErrorMessageModel.fromJson(errorJson));
      } catch (_) {
        throw ServerException(
          ErrorMessageModel(statusMessage: jsonDecode(e.toString())['message']),
        );
      }
    }
  }

  @override
  Future<void> addReview(AddRateParameters parameters) async {
    if (parameters.review == "" || parameters.rate == "") {
      throw ServerException(
        ErrorMessageModel(
            statusMessage: S
                .of(App.scaffoldMessengerKey.currentContext!)
                .please_fill_all_fields),
      );
    } else {
      try {
        final String response = await NetworkHttp(
                api: parameters.reviewableType=="radiology"?
                AppApi.addReviewRadiology:
                parameters.reviewableType=="laboratory"?
                AppApi.addReviewLaboratory:
                AppApi.addReview, isAuth: true, map: parameters.toFields())
            .postMultiData();
    print(parameters.toFields());
  //      final decoded = jsonDecode(response);

        // App.snackBar(body: 'appointment booked successfully', isSucess: true);
      } catch (e, stacktrace) {
        print("e:::::::");
        print(e);
        if (e is ServerException) rethrow;
        try {
          final errorJson = jsonDecode(e.toString());
           print(errorJson);  print("errorJson");
          throw ServerException(ErrorMessageModel.fromJson(errorJson));
        } catch (_) {
          throw ServerException(
            ErrorMessageModel(
                statusMessage: jsonDecode(e.toString())['message']),
          );
        }
      }
    }
  }
}
