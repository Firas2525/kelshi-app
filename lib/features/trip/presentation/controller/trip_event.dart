import 'package:equatable/equatable.dart';
import '../../domain/usecases/booking_trip_uc.dart';
import '../../domain/usecases/get_company_uc.dart';
import '../../domain/usecases/get_trips_search_uc.dart';

abstract class TripsEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

abstract class CompanyEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class GetCitiesRequested extends TripsEvent {}

class GetBookedTrips extends TripsEvent {}

class BusReadyToBookRequested extends TripsEvent {
  final List<String> names;
  final List<int> seats;
  BusReadyToBookRequested(this.names, this.seats);
}

class GetTripsSearchRequested extends TripsEvent {
  final GetTripsParameters parameters;
  GetTripsSearchRequested(this.parameters);

  @override
  List<Object?> get props => [parameters];
}

class GetCompanyEvent extends CompanyEvent {
  final GetCompanyParameters parameters;

  GetCompanyEvent({required this.parameters});
}

class BookingTripRequested extends TripsEvent {
  final BookingTripParameters parameters;
  BookingTripRequested(this.parameters);

  @override
  List<Object?> get props => [parameters];
}
