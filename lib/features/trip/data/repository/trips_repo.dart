import 'package:either_dart/either.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/trip/data/models/company_model.dart';
import 'package:super_app/features/trip/data/models/trip_model.dart';
import 'package:super_app/features/trip/domain/usecases/booking_trip_uc.dart';
import 'package:super_app/features/trip/domain/usecases/get_company_uc.dart';
import 'package:super_app/features/trip/domain/usecases/get_trips_search_uc.dart';
import 'package:super_app/features/user/data/models/city_model.dart';
import '../../../../core/network/error/exception.dart';
import '../../domain/repository/base_trips_repo.dart';
import '../datasource/trips_remote_data_source.dart';
import '../models/booking_model.dart';

class TripsRepo extends BaseTripsRepo {
  final BaseTripsRemoteDataSource baseTripsRemoteDataSource;

  TripsRepo(this.baseTripsRemoteDataSource);

  @override
  Future<Either<Failure, List<TripModel>>> getTripsSearch(
      GetTripsParameters parameters) async {
    try {
      final result = await baseTripsRemoteDataSource.getTripsSearch(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, List<BookingModel>>> getUserTrips(
      NoParameters parameters) async {
    try {
      final result = await baseTripsRemoteDataSource.getUserTrips(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, void>> bookingTrip(
      BookingTripParameters parameters) async {
    try {
      final result = await baseTripsRemoteDataSource.bookingTrip(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, CompanyModel>> getCompany(
      GetCompanyParameters parameters) async {
    try {
      final result = await baseTripsRemoteDataSource.getCompany(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, List<CityModel>>> getCities(
      NoParameters parameters) async {
    try {
      final result = await baseTripsRemoteDataSource.getCities(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }
}
