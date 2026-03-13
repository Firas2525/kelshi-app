part of 'search_bloc.dart';

abstract class SearchEvent extends Equatable {
  const SearchEvent();

  @override
  List<Object> get props => [];
}

class GetLatestSearchEvent extends SearchEvent {
  final NoParameters noParameters;

  const GetLatestSearchEvent({required this.noParameters});

  @override
  List<Object> get props => [noParameters];
}

class GetPopularSearchEvent extends SearchEvent {
  final NoParameters noParameters;

  const GetPopularSearchEvent({required this.noParameters});
  @override
  List<Object> get props => [noParameters];
}

class GetPropListSearchEvent extends SearchEvent {
  final GetPropParamters getPropParamters;

  const GetPropListSearchEvent({required this.getPropParamters});
  @override
  List<Object> get props => [getPropParamters];
}

class GetSalonListSearchEvent extends SearchEvent {
  final GetSalonsParameters getSalonsParameters;

  const GetSalonListSearchEvent({required this.getSalonsParameters});
  @override
  List<Object> get props => [getSalonsParameters];
}

class GetPharmaciesListSearchEvent extends SearchEvent {
  final GetPharmaciesParameters getPharmaciesParameters;

  const GetPharmaciesListSearchEvent({required this.getPharmaciesParameters});
  @override
  List<Object> get props => [getPharmaciesParameters];
}

class GetHospitalsListSearchEvent extends SearchEvent {
  final GetHospitalsParameters getHospitalsParameters;

  const GetHospitalsListSearchEvent({required this.getHospitalsParameters});
  @override
  List<Object> get props => [getHospitalsParameters];
}

class GetLaboratoriesListSearchEvent extends SearchEvent {
  final GetLaboratoryParameters getLaboratoriesParameters;

  const GetLaboratoriesListSearchEvent({required this.getLaboratoriesParameters});
  @override
  List<Object> get props => [getLaboratoriesParameters];
}
class GetRadiologiesListSearchEvent extends SearchEvent {
  final GetRadiologyParameters getRadiologiesParameters;

  const GetRadiologiesListSearchEvent({required this.getRadiologiesParameters});
  @override
  List<Object> get props => [getRadiologiesParameters];
}

class GetClinicsListSearchEvent extends SearchEvent {
  final GetClinicsParameters getClinicsParameters;

  const GetClinicsListSearchEvent({required this.getClinicsParameters});
  @override
  List<Object> get props => [getClinicsParameters];
}

class GetDoctorsListSearchEvent extends SearchEvent {
  final GetDoctorsParameters getDoctorsParameters;

  const GetDoctorsListSearchEvent({required this.getDoctorsParameters});
  @override
  List<Object> get props => [getDoctorsParameters];
}

class GetNursesListSearchEvent extends SearchEvent {
  final GetNursesParameters getNursesParameters;

  const GetNursesListSearchEvent({required this.getNursesParameters});
  @override
  List<Object> get props => [getNursesParameters];
}

class GetCarsListSearchEvent extends SearchEvent {
  final GetCarsParameters getCarsParameters;

  const GetCarsListSearchEvent({required this.getCarsParameters});
  @override
  List<Object> get props => [getCarsParameters];
}

class GetSearchEvent extends SearchEvent {
  final SentKeywordParameters sentKeywordParameters;

  const GetSearchEvent({required this.sentKeywordParameters});
  @override
  List<Object> get props => [sentKeywordParameters];
}

class GetSuggestionsEvent extends SearchEvent {
  final GetSuggestionsUcParameters getSuggestionsUcParameters;

  const GetSuggestionsEvent({required this.getSuggestionsUcParameters});
  @override
  List<Object> get props => [GetSuggestionsUcParameters];
}

/// Clear suggestions from state (UI requested to hide or clear suggestions)
class ClearSuggestionsEvent extends SearchEvent {
  const ClearSuggestionsEvent();
  @override
  List<Object> get props => [];
}
