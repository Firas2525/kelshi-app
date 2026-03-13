part of 'start_bloc.dart';

class StartState extends Equatable {
  final List<PropModel> propList;
  final RequestState propRequestState;
  final List<SalonModel> salonList;
  final RequestState salonRequestState;
  final List<CarModel> carList;
  final RequestState hsRequestState;
  final List<GModelService> hsList;
  final RequestState carRequestState;
  final RequestState citiesRequestState;
  final RequestState providerRequestState;
  final List<ClinicModel> clinicsList;
  final List<PharmacyModel> pharmaciesList;
  final RequestState healthcareRequestState;
  final RequestState startRequestState;
  final StartModel? startData;
  final List<CityModel> cities;
  final List<BaseCategoryModel> categories;

  const StartState(
      {this.propList = const [],
      this.salonList = const [],
      this.carList = const [],
      this.clinicsList = const [],
      this.pharmaciesList = const [],
      this.cities = const [],
      this.categories = const [],
      this.hsList = const [],
      this.startData,
      this.propRequestState = RequestState.loaded,
      this.hsRequestState = RequestState.loaded,
      this.salonRequestState = RequestState.loaded,
      this.healthcareRequestState = RequestState.loaded,
      this.citiesRequestState = RequestState.loaded,
      this.carRequestState = RequestState.loaded,
      this.startRequestState = RequestState.loaded,this.providerRequestState = RequestState.loading});

  StartState copyWith({
    List<PropModel>? propList,
    RequestState? propRequestState,
    List<SalonModel>? salonList,
    RequestState? salonRequestState,
    List<CarModel>? carList,
    RequestState? carRequestState,
    List<ClinicModel>? clinicsList,
    List<CityModel>? cities,
    List<PharmacyModel>? pharmaciesList,
    RequestState? healthcareRequestState,
    StartModel? startData,
    RequestState? startRequestState,
    RequestState? citiesRequestState,
    RequestState? providerRequestState,
    List<BaseCategoryModel>? categories,
     RequestState? hsRequestState,
     List<GModelService>? hsList
  }) {
    return StartState(
        propList: propList ?? this.propList,
        propRequestState: propRequestState ?? this.propRequestState,
        salonList: salonList ?? this.salonList,
        salonRequestState: salonRequestState ?? this.salonRequestState,
        carList: carList ?? this.carList,
        carRequestState: carRequestState ?? this.carRequestState,
        clinicsList: clinicsList ?? this.clinicsList,
        pharmaciesList: pharmaciesList ?? this.pharmaciesList,
        healthcareRequestState:
            healthcareRequestState ?? this.healthcareRequestState,
        startData: startData ?? this.startData,
        startRequestState: salonRequestState ?? this.startRequestState,
        citiesRequestState: citiesRequestState ?? this.citiesRequestState,
        cities: cities ?? this.cities,
        providerRequestState:providerRequestState??this.providerRequestState,
      categories: categories??this.categories,
      hsList:hsList??this.hsList,
      hsRequestState:hsRequestState??this.hsRequestState
    );
  }

  @override
  List<Object> get props => [
        propList,
        propRequestState,
        salonList,
        salonRequestState,
        carList,
        carRequestState,
        clinicsList,
        healthcareRequestState,
        startData ?? 0,
        startRequestState,
        pharmaciesList,
        cities,
        citiesRequestState,
    providerRequestState,
    categories,
    hsRequestState,
    hsList
      ];
}
