part of 'search_bloc.dart';

class SearchState extends Equatable {
  final List<LatestSearchModel> latestSearch;
  final List<PopularSearchModel> popularSearch;
  final List<PropModel> propList;
  final List<SalonModel> salonList;
  final List<PharmacyModel> pharmacyList;
  final List<ClinicModel> clinicList;
  final List<DoctorModel> doctorList;
  final List<DoctorModel> nursesList;
  final List<Hospital> hospitalList;
  final List<RadiologyModel> radiologyList;
  final List<LaboratoryModel> laboratoryList;
  final List<SuggestionModel> suggestions;
  final List<CarModel> carList;
  final List<dynamic> searchResults;
  final List<GModelService> homeServiceList;
  final ParamsModel propParamsModel;
  final ParamsModel salonParamsModel;
  final RequestState latestRequestState;
  final RequestState popularRequestState;
  final RequestState searchRequestState;
  final RequestState publicSearchRequestState;
  final RequestState suggestionsRequestState;
  final SentKeywordParameters sentKeywordParameters;
  final int searchHealthcareNumber;

  const SearchState({
    this.latestSearch = const [],
    this.popularSearch = const [],
    this.propList = const [],
    this.salonList = const [],
    this.pharmacyList = const [],
    this.clinicList = const [],
    this.nursesList = const [],
    this.searchResults=const[],
    this.doctorList = const [],
    this.laboratoryList = const [],
    this.radiologyList = const [],
    this.hospitalList = const [],
    this.homeServiceList = const [],
    this.carList = const [],
    this.suggestions = const [],
    this.sentKeywordParameters =
        const SentKeywordParameters(keyWord: "", page: null),
    this.propParamsModel =
        const ParamsModel(isEnd: false, page: 1, rowCount: null),
    this.salonParamsModel =
        const ParamsModel(isEnd: false, objectType: ObjectType.salon, page: 1),
    this.latestRequestState = RequestState.loaded,
    this.popularRequestState = RequestState.loaded,
    this.searchRequestState = RequestState.loaded,
    this.publicSearchRequestState = RequestState.loaded,
    this.suggestionsRequestState = RequestState.loaded,
    this.searchHealthcareNumber = 0,
  });

  SearchState copyWith(
      {List<LatestSearchModel>? latestSearch,
      List<PopularSearchModel>? popularSearch,
      List<PropModel>? propList,
      List<SalonModel>? salonList,
      List<PharmacyModel>? pharmacyList,
      List<Hospital>? hospitalList,
      List<ClinicModel>? clinicList,
      List<CarModel>? carList,
      List<DoctorModel>? doctorList,
      List<DoctorModel>? nursesList,

         List<RadiologyModel>? radiologyList,
         List<LaboratoryModel>? laboratoryList,
      List<SuggestionModel>? suggestionsList,
      ParamsModel? propParamsModel,
      ParamsModel? salonParamsModel,
      RequestState? latestRequestState,
      RequestState? popularRequestState,
      RequestState? searchRequestState,
      RequestState? publicSearchRequestState,
      RequestState? suggestionsRequestState,
      List<GModelService>? homeServiceList,
      List<dynamic>? searchResults,
      int? searchHealthcareNumber,
      SentKeywordParameters? sentKeywordParameters}) {
    return SearchState(
        latestSearch: latestSearch ?? this.latestSearch,
        popularSearch: popularSearch ?? this.popularSearch,
        propList: propList ?? this.propList,
        salonList: salonList ?? this.salonList,
        carList: carList ?? this.carList,
        pharmacyList: pharmacyList ?? this.pharmacyList,
        clinicList: clinicList ?? this.clinicList,
        doctorList: doctorList ?? this.doctorList,
        nursesList: nursesList ?? this.nursesList,
        radiologyList: radiologyList ?? this.radiologyList,
        laboratoryList: laboratoryList ?? this.laboratoryList ,
        suggestions: suggestionsList ?? this.suggestions,
        searchResults: searchResults ?? this.searchResults,
        hospitalList: hospitalList ?? this.hospitalList,
        propParamsModel: propParamsModel ?? this.propParamsModel,
        salonParamsModel: salonParamsModel ?? this.salonParamsModel,
        latestRequestState: latestRequestState ?? this.latestRequestState,
        suggestionsRequestState: suggestionsRequestState ?? this.suggestionsRequestState,
        popularRequestState: popularRequestState ?? this.popularRequestState,
        publicSearchRequestState: publicSearchRequestState??this.publicSearchRequestState,
        searchRequestState: searchRequestState ?? this.searchRequestState,
        searchHealthcareNumber:
            searchHealthcareNumber ?? this.searchHealthcareNumber,
        homeServiceList: homeServiceList ?? this.homeServiceList,
        sentKeywordParameters:
            sentKeywordParameters ?? this.sentKeywordParameters);
  }

  @override
  List<Object> get props => [
        latestSearch,
        popularSearch,
        propList,
        salonList,
        salonParamsModel,
        latestRequestState,
        popularRequestState,
        searchRequestState,
    publicSearchRequestState,
        pharmacyList,
        clinicList,
        doctorList,
        nursesList,
        carList,
        hospitalList,
    radiologyList,
    laboratoryList,
        searchHealthcareNumber,
        homeServiceList,
    searchResults,
        sentKeywordParameters,
    suggestions,
    suggestionsRequestState
      ];
}
