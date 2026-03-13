part of 'salon_bloc.dart';

class SalonState extends Equatable {
  final List<GModelService> services;
  final List<SubCategory> subcategories;
  final RequestState servicesRequestState;
  final RequestState salonRequestState;
  final RequestState salonByIdRequestState;
  final SalonModel? salon;

  const SalonState({
    this.services = const [],
    this.subcategories = const [],
    this.servicesRequestState = RequestState.loaded,
    this.salonRequestState = RequestState.loaded,
    this.salon,
    this.salonByIdRequestState = RequestState.loaded,
  });

  SalonState copyWith(
      {List<GModelService>? services,
      List<SubCategory>? subcategories,
      RequestState? servicesRequestState,
      RequestState? salonRequestState,
      SalonModel? salon,
      RequestState? salonByIdRequestState}) {
    return SalonState(
        services: services ?? this.services,
        subcategories: subcategories ?? this.subcategories,
        servicesRequestState: servicesRequestState ?? this.servicesRequestState,
        salonRequestState: salonRequestState ?? this.salonRequestState,
        salonByIdRequestState:
            salonByIdRequestState ?? this.salonByIdRequestState,
        salon: salon ?? this.salon);
  }

  @override
  List<Object> get props => [
        services,
        subcategories,
        servicesRequestState,
        salonRequestState,
        salonByIdRequestState,
        salon ?? ""
      ];
}
