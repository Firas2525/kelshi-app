import 'package:either_dart/either.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/trip/data/models/trip_model.dart';
import 'package:super_app/features/trip/domain/usecases/booking_trip_uc.dart';
import 'package:super_app/features/trip/domain/usecases/get_company_uc.dart';
import 'package:super_app/features/trip/domain/usecases/get_trips_search_uc.dart';
import 'package:super_app/features/user/data/models/city_model.dart';
import '../../../../core/network/error/failure.dart';
import '../../data/models/booking_model.dart';
import '../../data/models/company_model.dart';

abstract class BaseTripsRepo {
  Future<Either<Failure, List<TripModel>>> getTripsSearch(
      GetTripsParameters parameters);
  Future<Either<Failure, void>> bookingTrip(BookingTripParameters parameters);
  Future<Either<Failure, List<CityModel>>> getCities(NoParameters parameters);
  Future<Either<Failure, List<BookingModel>>> getUserTrips(
      NoParameters parameters);
  Future<Either<Failure, CompanyModel>> getCompany(
      GetCompanyParameters parameters);
}
