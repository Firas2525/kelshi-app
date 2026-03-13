part of 'home_serv_bloc.dart';

class HomeServState extends Equatable {
  final List<ServiceCategoryModel> servicesCategories;
  final List<GModelService> suggestedServices;
  final List<GModelService> services;
  final BookParameters bookParameters;
  final GModelService serviceModel;
  final bool servicesEnd;
  final int servicesPage;
  final RequestState servicesCategoriesRequestState;
  final RequestState suggestedServicesRequestState;
  final RequestState servicesRequestState;
  final RequestState homeServRequestState;

  const HomeServState({
    this.servicesCategories = const [],
    this.suggestedServices = const [],
    this.services = const [],
    this.bookParameters = const BookParameters(date: null, servicesID: -1),
    this.serviceModel = const GModelService(),
    this.servicesEnd = false,
    this.servicesPage = 1,
    this.servicesCategoriesRequestState = RequestState.loaded,
    this.suggestedServicesRequestState = RequestState.loaded,
    this.servicesRequestState = RequestState.loaded,
    this.homeServRequestState = RequestState.loaded,
  });

  HomeServState copyWith(
      {List<ServiceCategoryModel>? servicesCategories,
      List<GModelService>? suggestedServices,
      List<GModelService>? services,
      BookParameters? bookParameters,
      GModelService? serviceModel,
      bool? servicesEnd,
      int? servicesPage,
      RequestState? servicesCategoriesRequestState,
      RequestState? suggestedServicesRequestState,
      RequestState? servicesRequestState,
      RequestState? homeServRequestState}) {
    return HomeServState(
        servicesCategories: servicesCategories ?? this.servicesCategories,
        suggestedServices: suggestedServices ?? this.suggestedServices,
        services: services ?? this.services,
        bookParameters: bookParameters ?? this.bookParameters,
        serviceModel: serviceModel ?? this.serviceModel,
        servicesEnd: servicesEnd ?? this.servicesEnd,
        servicesPage: servicesPage ?? this.servicesPage,
        servicesCategoriesRequestState: servicesCategoriesRequestState ??
            this.servicesCategoriesRequestState,
        suggestedServicesRequestState:
            suggestedServicesRequestState ?? this.suggestedServicesRequestState,
        servicesRequestState: servicesRequestState ?? this.servicesRequestState,
        homeServRequestState:
            homeServRequestState ?? this.homeServRequestState);
  }

  @override
  List<Object> get props => [
        servicesCategories,
        suggestedServices,
        services,
        bookParameters,
        serviceModel,
        servicesEnd,
        servicesPage,
        servicesCategoriesRequestState,
        suggestedServicesRequestState,
        servicesRequestState,
        homeServRequestState
      ];
}
