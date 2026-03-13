import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/cars/domain/usecases/get_cars_uc.dart';
import 'package:super_app/features/healthcare/data/models/clinic_model.dart';
import 'package:super_app/features/healthcare/data/models/pharmacy_model.dart';
import 'package:super_app/features/home/domain/usecases/get_prop_list_uc.dart';
import 'package:super_app/features/home/domain/usecases/get_salons_uc.dart';
import 'package:super_app/features/home/presentation/controller/home_bloc.dart';
import 'package:super_app/features/home_service/presentation/controller/home_serv_bloc.dart';
import 'package:super_app/features/start/data/models/start_model.dart';
import 'package:super_app/features/start/domain/usecases/add_provider_uc.dart';
import 'package:super_app/features/start/domain/usecases/get_start_uc.dart';
import 'package:super_app/features/user/domain/usecases/get_cities_uc.dart';
import 'package:super_app/features/start/domain/usecases/get_categories_uc.dart';
import '../../../../core/general_models/home_service_model/g_model_service.dart';
import '../../../../core/utils/enums.dart';
import '../../../cars/data/models/car_model/car_model.dart';
import '../../../healthcare/domain/usecases/get_healthcare.dart';
import '../../../healthcare/presentation/controller/healthcare_bloc.dart';
import '../../../home/data/models/prop_model/prop_model.dart';
import '../../../home_service/domain/usecases/get_services_uc.dart';
import '../../../salon/data/models/salon_model/salon_model.dart';
import '../../../user/data/models/city_model.dart';
import '../../data/models/base_category_model.dart';


part 'start_event.dart';

part 'start_state.dart';

class StartBloc extends Bloc<StartEvent, StartState> {
  final GetPropListUc getPropListUc;
  final GetSalonsUc getSalonsUc;
  final GetCarsUc getCarsUc;
  final GetHealthcareUc getHealthcareUc;
  final GetStartUc getStartUc;
  final GetCitiesUc getCitiesUc;
  final GetHomeServicesUc getHomeServicesUc;
  final GetBaseCategoriesUc getCategoriesUc;
  final AddProviderUc addProviderUc;

  StartBloc(
      this.getPropListUc,
      this.getSalonsUc,
      this.getCarsUc,
      this.getStartUc,
      this.getHealthcareUc,
      this.getCategoriesUc,
      this.getCitiesUc,
      this.addProviderUc,
      this.getHomeServicesUc)
      : super(StartState()) {
    on<GetStartPropListEvent>(_getStartPropList);
    on<GetStartSalonListEvent>(_getStartSalonList);
    on<GetStartCarsListEvent>(_getStartCarsList);
    on<GetHealthcareEvent>(_getHealthcareList);
    on<GetStartEvent>(_getStart);
    on<GetCitiesRequested>(_getCities);
    on<AddProviderEvent>(_addProvider);
    on<GetCategoriesEvent>(_getBaseCategories);
    on<GetHomeServicesEvent>(_getHomeServicesEvent);
  }

  FutureOr<void> _getStart(
      GetStartEvent event, Emitter<StartState> emit) async {
    emit(state.copyWith(startRequestState: RequestState.loading));
    final result = await getStartUc.call(NoParameters());
    result.fold(
        (l) => emit(state.copyWith(startRequestState: RequestState.error)),
        (r) => emit(state.copyWith(
            startRequestState: RequestState.loaded, startData: r)));
  }



  FutureOr<void> _getHomeServicesEvent(
      GetHomeServicesEvent event, Emitter<StartState> emit) async {
    emit(state.copyWith(propRequestState: RequestState.loading));
    final result = await getHomeServicesUc.call(event.getHomeServicesParameters);
    result.fold(
        (l) => emit(state.copyWith(propRequestState: RequestState.error)),
        (r) => emit(state.copyWith(
            propRequestState: RequestState.loaded, hsList: r.$1)));
  }

  FutureOr<void> _getStartPropList(
      GetStartPropListEvent event, Emitter<StartState> emit) async {
    emit(state.copyWith(propRequestState: RequestState.loading));
    final result = await getPropListUc.call(event.getPropParamters);
    result.fold(
        (l) => emit(state.copyWith(propRequestState: RequestState.error)),
        (r) => emit(state.copyWith(
            propRequestState: RequestState.loaded, propList: r.$1)));
  }

  FutureOr<void> _getStartSalonList(
      GetStartSalonListEvent event, Emitter<StartState> emit) async {
    emit(state.copyWith(salonRequestState: RequestState.loading));
    final result = await getSalonsUc.call(event.getSalonsParameters);
    result.fold(
        (l) => emit(state.copyWith(salonRequestState: RequestState.error)),
        (r) => emit(state.copyWith(
            salonRequestState: RequestState.loaded, salonList: r)));
  }

  FutureOr<void> _getStartCarsList(
      GetStartCarsListEvent event, Emitter<StartState> emit) async {
    emit(state.copyWith(carRequestState: RequestState.loading));
    final result = await getCarsUc.call(event.getCarsParameters);
    result.fold(
        (l) => emit(state.copyWith(carRequestState: RequestState.error)),
        (r) => emit(
            state.copyWith(carRequestState: RequestState.loaded, carList: r)));
  }

  FutureOr<void> _getHealthcareList(
      GetHealthcareEvent event, Emitter<StartState> emit) async {
    emit(state.copyWith(healthcareRequestState: RequestState.loading));
    final result = await getHealthcareUc.call(event.getHealthcareParameters);

    result.fold(
        (l) => emit(state.copyWith(healthcareRequestState: RequestState.error)),
        (r) {
      emit(state.copyWith(
          healthcareRequestState: RequestState.loaded,
          clinicsList: r.clinics,
          pharmaciesList: r.pharmacies));
    });
  }

  FutureOr<void> _getCities(
      GetCitiesRequested event, Emitter<StartState> emit) async {
    emit(state.copyWith(citiesRequestState: RequestState.loading));
    final result = await getCitiesUc.call(NoParameters());

    result.fold(
        (l) => emit(state.copyWith(citiesRequestState: RequestState.error)),
        (r) {
      emit(state.copyWith(
        citiesRequestState: RequestState.loaded,
        cities: r,
      ));
    });
  }

  FutureOr<void> _getBaseCategories(
      GetCategoriesEvent event, Emitter<StartState> emit) async {
    emit(state.copyWith(citiesRequestState: RequestState.loading));
    final result = await getCategoriesUc.call(NoParameters());

    result.fold(
        (l) => emit(state.copyWith(citiesRequestState: RequestState.error)),
        (r) {
          print(r);
      emit(state.copyWith(
        citiesRequestState: RequestState.loaded,
        categories: r,
      ));
    });
  }

  FutureOr<void> _addProvider(
      AddProviderEvent event, Emitter<StartState> emit) async {
    emit(state.copyWith(citiesRequestState: RequestState.loading,providerRequestState: RequestState.loading,));
    final result = await addProviderUc.call(event.addProviderParameters);

    result.fold(
        (l) => emit(state.copyWith(citiesRequestState: RequestState.loaded,providerRequestState: RequestState.error)),
        (r) {
      emit(state.copyWith(
        citiesRequestState: RequestState.loaded,
        providerRequestState:RequestState.loaded,
      ));
    });
  }
}
