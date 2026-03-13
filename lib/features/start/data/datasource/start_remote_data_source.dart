import 'dart:convert';
import 'dart:developer';
import 'package:equatable/equatable.dart';
import 'package:super_app/core/network/local_shared.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/cars/data/models/car_model/car_model.dart';
import 'package:super_app/features/healthcare/data/models/clinic_model.dart';
import 'package:super_app/features/healthcare/data/models/doctor_model.dart';
import 'package:super_app/features/healthcare/data/models/pharmacy_model.dart';
import 'package:super_app/features/home/data/models/business_model/business_model.dart';
import 'package:super_app/features/home/data/models/prop_model/prop_model.dart';
import 'package:super_app/features/home/data/models/saved_model.dart';
import 'package:super_app/features/home/domain/usecases/get_prop_list_uc.dart';
import 'package:super_app/features/home/domain/usecases/save_item_uc.dart';
import 'package:super_app/features/salon/data/models/salon_model/salon_model.dart';
import 'package:super_app/features/start/data/models/base_category_model.dart';
import 'package:super_app/features/start/data/models/start_model.dart';
import 'package:super_app/features/start/domain/usecases/add_provider_uc.dart';
import 'package:super_app/features/start/domain/usecases/get_business_by_id_uc.dart';
import '../../../../core/network/error/error_message_model.dart';
import '../../../../core/network/error/exception.dart';
import '../../../../core/network/network_http.dart';
import '../../../../core/utils/app_api.dart';
import '../models/app_category_model.dart';

abstract class BaseStartRemoteDataSource {
  Future<StartModel> getStart(NoParameters parameters);

  Future<AppCategoryModel> getBusinessById(
      GetBusinessByIdParameters parameters);

  Future<void> addProvider(AddProviderParameters parameters);

  Future<List<BaseCategoryModel>> getBaseCategories(NoParameters parameters);

  Future<void> startApi(NoParameters parameters);
}

class StartRemoteDataSource extends BaseStartRemoteDataSource {
  @override
  Future<StartModel> getStart(NoParameters parameters) async {
    try {
      startApi(NoParameters());

      final String data = await NetworkHttp(api: AppApi.getStart).getData();

      StartModel start = StartModel.fromJson(jsonDecode(data));

      return start;
    } catch (e, stacktrace) {
       print(e);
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
  Future<List<BaseCategoryModel>> getBaseCategories(
      NoParameters parameters) async {
    try {
      final String data =
          await NetworkHttp(api: AppApi.getBaseCategories).getData();

      final List<BaseCategoryModel> categories = List<BaseCategoryModel>.from(
        jsonDecode(data)['data'].map((e) => BaseCategoryModel.fromJson(e)),
      );
      return categories;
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
  Future<AppCategoryModel> getBusinessById(
      GetBusinessByIdParameters parameters) async {
    try {
      final String data = parameters.type == "car"
          ? await NetworkHttp(
                  api: parameters.type == "car"
                      ? AppApi.getCar + "?id=${parameters.id}"
                      : parameters.type == "doctor"?  AppApi.getDoctorById + "${parameters.id}":
                  AppApi.getBusinessById + "${parameters.id}")
              .postMultiData()
          : await NetworkHttp(
                  api: parameters.type == "car"
                      ? AppApi.getCar + "?id=${parameters.id}"
                      : parameters.type == "doctor"? AppApi.getDoctorById + "${parameters.id}":
                  AppApi.getBusinessById + "${parameters.id}")
              .getData();
      if (parameters.type == "salon") {
        SalonModel salon = SalonModel.fromJson(jsonDecode(data)['data']);

        return AppCategoryModel(
            car: null,
            salon: salon,
            pharmacy: null,
            clinic: null,
            property: null);
      } else if (parameters.type == "pharmacy") {
        PharmacyModel pharmacy =
            PharmacyModel.fromJson(jsonDecode(data)['data']);

        return AppCategoryModel(
            car: null,
            salon: null,
            pharmacy: pharmacy,
            clinic: null,
            property: null);
      } else if (parameters.type == "clinic") {
        ClinicModel clinic = ClinicModel.fromJson(jsonDecode(data)['data']);

        return AppCategoryModel(
            car: null,
            salon: null,
            pharmacy: null,
            clinic: clinic,
            property: null);
      } else if (parameters.type == "doctor") {
        DoctorModel doctor = DoctorModel.fromJson(jsonDecode(data)['data']);

        return AppCategoryModel(
            car: null,
            salon: null,
            pharmacy: null,
            clinic: null,
            property: null,
          doctor: doctor
        );
      } else if (parameters.type == "car") {
        CarModel car = CarModel.fromJson(jsonDecode(data)['data']);

        return AppCategoryModel(
            car: car,
            salon: null,
            pharmacy: null,
            clinic: null,
            property: null);
      }

      return AppCategoryModel(
          car: null, salon: null, pharmacy: null, clinic: null, property: null);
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
  Future<void> addProvider(AddProviderParameters parameters) async {
    try {
      final String data = await NetworkHttp(
              api: AppApi.addProvider, params: parameters.toFields(),)
          .postData();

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
  Future<void> startApi(NoParameters parameters) async {
    try {
      final String data = await NetworkHttp(api: AppApi.visit).postMultiData();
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
}
