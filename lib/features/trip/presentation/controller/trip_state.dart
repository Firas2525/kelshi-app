import 'package:equatable/equatable.dart';
import 'package:super_app/features/trip/data/models/booking_model.dart';
import 'package:super_app/features/trip/data/models/company_model.dart';
import 'package:super_app/features/trip/domain/usecases/get_trips_search_uc.dart';

import '../../../user/data/models/city_model.dart';
import '../../data/models/trip_model.dart';

abstract class TripsState extends Equatable {
  @override
  List<Object?> get props => [];
}

abstract class CompanyState extends Equatable {
  @override
  List<Object?> get props => [];
}

class TripsInitial extends TripsState {}

class TripsLoading extends TripsState {}

class TripsFailure extends TripsState {
  final String message;
  TripsFailure(this.message);

  @override
  List<Object?> get props => [message];
}

// ✅ جلب المدن
class CitiesLoaded extends TripsState {
  final List<CityModel> cities;
  CitiesLoaded(this.cities);

  @override
  List<Object?> get props => [cities];
}

// ✅ جلب المدن
class BusReadyToBook extends TripsState {
  List<String> names = [];
  List<int> seats = [];
  String phone = "";
  String email = "";
  BusReadyToBook(this.names, this.seats);

  @override
  List<Object?> get props => [names, seats];
}

class TripsLoaded extends TripsState {
  final List<TripModel> trips;
  final GetTripsParameters parameters;
  TripsLoaded(this.trips, this.parameters);

  @override
  List<Object?> get props => [trips, parameters];
}

class CompanyLoaded extends CompanyState {
  final CompanyModel company;
  CompanyLoaded(this.company);

  @override
  List<Object?> get props => [company];
}

class BookingTripsLoaded extends TripsState {
  final List<BookingModel> trips;
  BookingTripsLoaded(this.trips);

  @override
  List<Object?> get props => [trips];
}

class CompanyInitial extends CompanyState {}
class CompanyLoading extends CompanyState {}
class CompanyError extends CompanyState {}
class BookingTripSuccess extends TripsState {}
