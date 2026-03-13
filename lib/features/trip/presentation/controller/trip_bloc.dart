import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/features/trip/domain/usecases/get_company_uc.dart';
import 'package:super_app/features/trip/domain/usecases/get_user_trips_uc.dart';
import 'package:super_app/features/trip/presentation/controller/trip_event.dart';
import 'package:super_app/features/trip/presentation/controller/trip_state.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../../domain/usecases/booking_trip_uc.dart';
import '../../domain/usecases/get_cities.dart';
import '../../domain/usecases/get_trips_search_uc.dart';

class TripsBloc extends Bloc<TripsEvent, TripsState> {
  final GetSyrianCitiesUc getCitiesUc;
  final GetTripsSearchUc getTripsSearchUc;
  final BookingTripUc bookingTripUc;
  final GetUserTripsUc getUserTripsUc;

  TripsBloc(
    this.getCitiesUc,
    this.getTripsSearchUc,
    this.bookingTripUc,
    this.getUserTripsUc,
  ) : super(TripsInitial()) {
    on<GetCitiesRequested>((event, emit) async {
      emit(TripsLoading());
      final result = await getCitiesUc(const NoParameters());
      result.fold(
        (failure) => emit(TripsFailure(failure.message)),
        (cities) => emit(CitiesLoaded(cities)),
      );
    });

    on<GetBookedTrips>((event, emit) async {
      emit(TripsLoading());
      final result = await getUserTripsUc(const NoParameters());
      result.fold(
        (failure) => emit(TripsFailure(failure.message)),
        (trips) => emit(BookingTripsLoaded(trips)),
      );
    });

    on<GetTripsSearchRequested>((event, emit) async {
      emit(TripsLoading());
      final result = await getTripsSearchUc(event.parameters);
      result.fold(
        (failure) => emit(TripsFailure(failure.message)),
        (trips) => emit(TripsLoaded(trips, event.parameters)),
      );
    });

    on<BusReadyToBookRequested>((event, emit) async {
      emit(BusReadyToBook(event.names, event.seats));
    });

    on<BookingTripRequested>((event, emit) async {
      emit(TripsLoading());
      final result = await bookingTripUc(event.parameters);
      result.fold(
        (failure) => emit(TripsFailure(failure.message)),
        (_) => emit(BookingTripSuccess()),
      );
    });
  }
}

class CompanyBloc extends Bloc<CompanyEvent, CompanyState> {

  final GetCompanyUc getCompanyUc;

  CompanyBloc(
    this.getCompanyUc,
  ) : super(CompanyInitial()) {

    on<GetCompanyEvent>((event, emit) async {
      emit(CompanyLoading());
      final result = await getCompanyUc(
          GetCompanyParameters(companyId: event.parameters.companyId, date: event.parameters.date));
      result.fold(
        (failure) => emit(CompanyError()),
        (company) => emit(CompanyLoaded(company)),
      );
    });


  }
}
