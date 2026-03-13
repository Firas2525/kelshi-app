import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/core/general_models/home_service_model/g_model_service.dart';
import 'package:super_app/features/home_service/data/models/service_category_model.dart';
import 'package:super_app/features/home_service/domain/usecases/add_home_service_review_uc.dart';
import 'package:super_app/features/home_service/domain/usecases/get_services_categories_uc.dart';
import 'package:super_app/features/home_service/domain/usecases/get_suggested_services_uc.dart';

import '../../../../core/utils/enums.dart';
import '../../../salon/domain/usecases/book_salon_uc.dart';
import '../../domain/usecases/get_service_uc.dart';
import '../../domain/usecases/get_services_uc.dart';

part 'home_serv_event.dart';
part 'home_serv_state.dart';

class HomeServBloc extends Bloc<HomeServEvent, HomeServState> {
  final GetServicesCategoriesUc getServicesCategoriesUc;
  final GetSuggestedServicesUc getSuggestedServicesUc;
  final GetHomeServicesUc getHomeServicesUc;
  final BookUc bookUc;
  final AddHomeServiceReviewUc addHomeServiceReviewUc;
  final GetServiceUc getServiceUc;
  HomeServBloc(
      this.getServicesCategoriesUc,
      this.getSuggestedServicesUc,
      this.getHomeServicesUc,
      this.bookUc,
      this.addHomeServiceReviewUc,
      this.getServiceUc)
      : super(HomeServState()) {
    on<GetServicesCategoriesEvent>(_getServicesCategories);
    on<GetSuggestedServicesEvent>(_getSuggestedServices);
    on<GetHomeServicesEvent>(_getHomeServices);
    on<BookHomeServEvent>(_bookHomeServ);
    on<AddHomeServiceReviewEvent>(_addHomeServiceReview);
    on<GetServiceEvent>(_getService);
  }

  FutureOr<void> _getServicesCategories(
      GetServicesCategoriesEvent event, Emitter<HomeServState> emit) async {
    emit(state.copyWith(servicesCategoriesRequestState: RequestState.loading));
    final result = await getServicesCategoriesUc.call(event.noParameters);
    result.fold(
        (l) => emit(
            state.copyWith(servicesCategoriesRequestState: RequestState.error)),
        (r) => emit(state.copyWith(
            servicesCategoriesRequestState: RequestState.loaded,
            servicesCategories: r)));
  }

  FutureOr<void> _getSuggestedServices(
      GetSuggestedServicesEvent event, Emitter<HomeServState> emit) async {
    emit(state.copyWith(suggestedServicesRequestState: RequestState.loading));
    final result = await getSuggestedServicesUc.call(event.noParameters);
    result.fold(
        (l) => emit(
            state.copyWith(suggestedServicesRequestState: RequestState.error)),
        (r) => emit(state.copyWith(
            suggestedServicesRequestState: RequestState.loaded,
            suggestedServices: r)));
  }

  FutureOr<void> _bookHomeServ(
      BookHomeServEvent event, Emitter<HomeServState> emit) async {
    emit(state.copyWith(homeServRequestState: RequestState.loading));
    final result = await bookUc.call(event.bookParameters);
    result.fold(
        (l) => emit(state.copyWith(homeServRequestState: RequestState.error)),
        (r) {
      emit(state.copyWith(
          homeServRequestState: RequestState.loaded,
          bookParameters: event.bookParameters));
    });
  }

  FutureOr<void> _addHomeServiceReview(
      AddHomeServiceReviewEvent event, Emitter<HomeServState> emit) async {
    emit(state.copyWith(servicesRequestState: RequestState.loading));
    final result =
        await addHomeServiceReviewUc.call(event.addHomeServiceReviewParameters);
    result.fold(
        (l) => emit(state.copyWith(servicesRequestState: RequestState.error)),
        (r) {
      emit(state.copyWith(
          servicesRequestState: RequestState.loaded, serviceModel: r));
    });
  }

  FutureOr<void> _getHomeServices(
      GetHomeServicesEvent event, Emitter<HomeServState> emit) async {
    emit(state.copyWith(
        servicesRequestState: RequestState.loading,
        services:
            event.getHomeServicesParameters.page == 1 ? [] : state.services));
    final result =
        await getHomeServicesUc.call(event.getHomeServicesParameters);
    result.fold(
        (l) => emit(state.copyWith(servicesRequestState: RequestState.error)),
        (r) {
      List<GModelService> services = List.from(state.services);
      services.addAll(r.$1);
      emit(state.copyWith(
          servicesRequestState: RequestState.loaded,
          services: services,
          servicesEnd: r.$2,
          servicesPage: event.getHomeServicesParameters.page + 1));
    });
  }

  FutureOr<void> _getService(
      GetServiceEvent event, Emitter<HomeServState> emit) async {
    emit(state.copyWith(homeServRequestState: RequestState.loading));
    final result = await getServiceUc.call(event.getServiceParameters);
    result.fold(
        (l) => emit(state.copyWith(homeServRequestState: RequestState.error)),
        (r) => emit(state.copyWith(
            homeServRequestState: RequestState.loaded, serviceModel: r)));
  }
}
