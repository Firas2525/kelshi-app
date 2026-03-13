part of 'entain_bloc.dart';

class EntainState extends Equatable {
  final List<ServiceCategoryModel> servicesCategories;
  final RequestState categoriesRequestState;
  final RequestState entainRequestState;

  const EntainState({
    this.servicesCategories = const [],
    this.categoriesRequestState = RequestState.loaded,
    this.entainRequestState = RequestState.loaded,
  });

  EntainState copyWith(
      {List<ServiceCategoryModel>? servicesCategories,
      RequestState? categoriesRequestState,
      RequestState? entainRequestState}) {
    return EntainState(
        servicesCategories: servicesCategories ?? this.servicesCategories,
        categoriesRequestState:
            categoriesRequestState ?? this.categoriesRequestState,
        entainRequestState: entainRequestState ?? this.entainRequestState);
  }

  @override
  List<Object> get props =>
      [servicesCategories, categoriesRequestState, entainRequestState];
}
