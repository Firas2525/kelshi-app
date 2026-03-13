import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/cars/data/models/car_make_model.dart';
import 'package:super_app/features/cars/data/models/car_model/car_color_model.dart';
import 'package:super_app/features/cars/data/models/car_model/car_model.dart';
import 'package:super_app/features/cars/domain/usecases/get_cars_makes_uc.dart';

import '../../../../core/utils/enums.dart';
import '../../../start/domain/usecases/get_business_by_id_uc.dart';
import '../../../user/domain/usecases/get_cities_uc.dart';
import '../../domain/usecases/get_cars_models_uc.dart';
import '../../domain/usecases/get_cars_uc.dart';
import '../../domain/usecases/inquiry_car_uc.dart';

part 'cars_event.dart';
part 'cars_state.dart';

class CarsBloc extends Bloc<CarsEvent, CarsState> {
  final GetCarsMakesUc getCarsMakesUc;
  final GetCarsUc getCarsUc;
  final GetCarsModelsUc getCarsModelsUc;
  final InquiryCarUc inquiryCarUc;
  final GetBusinessByIdUc getBusinessByIdUc;
  final GetCitiesUc getCitiesUc;

  CarsBloc(this.getCarsMakesUc, this.getCarsUc, this.getCarsModelsUc,
      this.inquiryCarUc, this.getBusinessByIdUc, this.getCitiesUc)
      : super(CarsState()) {
    on<GetCarsMakesEvent>(_getCarsMakes);
    on<GetCarsModelsEvent>(_getCarsModels);
    on<GetCarsEvent>(_getCars);
    on<InquiryCarEvent>(_inquiryCar);
    on<GetCarByIdEvent>(_getCar);
    on<GetCarsCitiesEvent>(_getCarsCities);
  }

  FutureOr<void> _getCarsCities(
      GetCarsCitiesEvent event, Emitter<CarsState> emit) async {
    emit(state.copyWith(carByIdRequestState: RequestState.loading));
    final result = await getCitiesUc.call(event.noParameters);
    result.fold(
        (l) => emit(state.copyWith(carByIdRequestState: RequestState.error)),
        (r) => emit(state.copyWith(carByIdRequestState: RequestState.loaded)));
  }

  FutureOr<void> _getCarsMakes(
      GetCarsMakesEvent event, Emitter<CarsState> emit) async {
    emit(state.copyWith(carsMakesRequestState: RequestState.loading));
    final result = await getCarsMakesUc.call(event.noParameters);
    result.fold(
        (l) => emit(state.copyWith(carsMakesRequestState: RequestState.error)),
        (r) => emit(state.copyWith(
            carsMakesRequestState: RequestState.loaded,
            carMakes: r.$1,
            colors: r.$2)));
  }

  FutureOr<void> _getCarsModels(
      GetCarsModelsEvent event, Emitter<CarsState> emit) async {
    emit(state.copyWith(carsMakesRequestState: RequestState.loading));
    final result = await getCarsModelsUc.call(event.getCarsModelsParameters);
    result.fold(
        (l) => emit(state.copyWith(carsMakesRequestState: RequestState.error)),
        (r) => emit(state.copyWith(
            carsMakesRequestState: RequestState.loaded, carMakes: r)));
  }

  FutureOr<void> _getCars(GetCarsEvent event, Emitter<CarsState> emit) async {
    emit(state.copyWith(
        carsRequestState: RequestState.loading,
        cars: event.getCarsParameters.clearData ? [] : state.cars));
    final result = await getCarsUc.call(event.getCarsParameters);
    result.fold(
        (l) => emit(state.copyWith(carsRequestState: RequestState.error)),
        (r) => emit(
            state.copyWith(carsRequestState: RequestState.loaded, cars: r)));
  }

  FutureOr<void> _inquiryCar(
      InquiryCarEvent event, Emitter<CarsState> emit) async {
    emit(state.copyWith(carsRequestState: RequestState.loading));
    final result = await inquiryCarUc.call(event.inquiryCarParameters);
    result.fold(
        (l) => emit(state.copyWith(carsRequestState: RequestState.error)),
        (r) => emit(state.copyWith(carsRequestState: RequestState.loaded)));
  }

  FutureOr<void> _getCar(GetCarByIdEvent event, Emitter<CarsState> emit) async {
    emit(state.copyWith(carByIdRequestState: RequestState.loading));
    final result =
        await getBusinessByIdUc.call(event.getBusinessByIdParameters);
    result.fold(
        (l) => emit(state.copyWith(carByIdRequestState: RequestState.error)),
        (r) => emit(state.copyWith(
            carByIdRequestState: RequestState.loaded, car: r.car)));
  }
}
