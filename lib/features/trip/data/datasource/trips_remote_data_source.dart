import 'dart:convert';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/trip/data/models/trip_model.dart';
import 'package:super_app/features/trip/domain/usecases/booking_trip_uc.dart';
import 'package:super_app/features/trip/domain/usecases/get_company_uc.dart';
import 'package:super_app/features/trip/domain/usecases/get_trips_search_uc.dart';
import 'package:super_app/features/user/data/models/city_model.dart';
import '../../../../app.dart';
import '../../../../core/network/error/error_message_model.dart';
import '../../../../core/network/error/exception.dart';
import '../../../../core/network/network_http.dart';
import '../../../../core/utils/app_api.dart';
import '../models/booking_model.dart';
import '../models/company_model.dart';

abstract class BaseTripsRemoteDataSource {
  Future<List<TripModel>> getTripsSearch(GetTripsParameters parameters);

  Future<void> bookingTrip(BookingTripParameters parameters);

  Future<List<CityModel>> getCities(NoParameters parameters);

  Future<List<BookingModel>> getUserTrips(NoParameters parameters);

  Future<CompanyModel> getCompany(GetCompanyParameters parameters);
}

class TripsRemoteDataSource extends BaseTripsRemoteDataSource {
  @override
  Future<List<TripModel>> getTripsSearch(GetTripsParameters parameters) async {
    try {
      final String response = await NetworkHttp(
              api:
                  "${AppApi.getTripsResults}?from_city_id=${parameters.fromCityId}&to_city_id=${parameters.toCityId}&date=${parameters.date}&vehicle_type=${parameters.vehicleType}&number_of_travers=${parameters.numberOfTravers}",
              isAuth: false)
          .getData();

      final data = jsonDecode(response)['data'];

      final trips = (data as List).map((e) => TripModel.fromJson(e)).toList();

      return trips;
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
  Future<void> bookingTrip(BookingTripParameters parameters) async {
    try {
      print(parameters.toFileds());
      final String response = await NetworkHttp(
              api: AppApi.bookingTrip, isAuth: true, map: parameters.toFileds())
          .postMultiData();
      print(jsonDecode(response));
      App.snackBar(body: jsonDecode(response)['message'], isSucess: true);
      return;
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
  Future<List<CityModel>> getCities(NoParameters parameters) async {
    try {
      final String response =
          await NetworkHttp(api: AppApi.getCities, isAuth: false).postData();
      final data = jsonDecode(response);
      final cities =
          (data['data'] as List).map((e) => CityModel.fromJson(e)).toList();

      return cities;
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
  Future<List<BookingModel>> getUserTrips(NoParameters parameters) async {
    try {
      final response =
      await NetworkHttp(api: AppApi.userTrips, isAuth: true).getData();

      final decoded = response is String ? jsonDecode(response) : response;

      final data = decoded['data'];

      final trips =
      (data as List).map((e) => BookingModel.fromJson(e)).toList();

      return trips;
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

  void debugPrintFull(String text) {
    const int chunkSize = 800;
    for (int i = 0; i < text.length; i += chunkSize) {
      print(
        text.substring(
          i,
          i + chunkSize > text.length ? text.length : i + chunkSize,
        ),
      );
    }
  }


  @override
  Future<CompanyModel> getCompany(GetCompanyParameters parameters) async {
    try {
      final String response = await NetworkHttp(
              api:
                  '${AppApi.getCompany}/${parameters.companyId}?date=${parameters.date}',
              isAuth: false)
          .postData();
      final data = jsonDecode(response)['data'];
      final company = CompanyModel.fromJson(data);
      return company;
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
