part of 'filters_bloc.dart';

abstract class FiltersEvent extends Equatable {
  const FiltersEvent();

  @override
  List<Object> get props => [];
}

class GetFiltersEvent extends FiltersEvent {
  final NoParameters noParameters;

  const GetFiltersEvent({required this.noParameters});

  @override
  List<Object> get props => [noParameters];
}

class SaveFiltersPickedParametersEvent extends FiltersEvent {
  final FiltersPickedParameters filtersPickedParameters;

  const SaveFiltersPickedParametersEvent(
      {required this.filtersPickedParameters});

  @override
  List<Object> get props => [filtersPickedParameters];
}

class GetSubCategoriesEvent extends FiltersEvent {
  final GetSubCategoriesParameters getSubCategoriesParameters;

  const GetSubCategoriesEvent({required this.getSubCategoriesParameters});

  @override
  List<Object> get props => [getSubCategoriesParameters];
}

class GetMaxDistanceEvent extends FiltersEvent {
  final GetMaxDistanceParameters getMaxDistanceParameters;

  const GetMaxDistanceEvent({required this.getMaxDistanceParameters});

  @override
  List<Object> get props => [getMaxDistanceParameters];
}
