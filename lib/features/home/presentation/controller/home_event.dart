part of 'home_bloc.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object> get props => [];
}

class GetPropEvent extends HomeEvent {
  final GetPropParamters getPropParamters;

  const GetPropEvent({required this.getPropParamters});

  @override
  List<Object> get props => [getPropParamters];
}

class GetSalonEvent extends HomeEvent {
  final GetSalonsParameters getSalonParameters;

  const GetSalonEvent({required this.getSalonParameters});

  @override
  List<Object> get props => [getSalonParameters];
}

class GetCategoriesEvent extends HomeEvent {
  final NoParameters noParameters;

  const GetCategoriesEvent({required this.noParameters});

  @override
  List<Object> get props => [noParameters];
}

class SaveItemEvent extends HomeEvent {
  final SaveItemParameters saveItemParameters;

  const SaveItemEvent({required this.saveItemParameters});

  @override
  List<Object> get props => [saveItemParameters];
}

class GetSaveItemsEvent extends HomeEvent {
  final NoParameters noParameters;

  const GetSaveItemsEvent({required this.noParameters});

  @override
  List<Object> get props => [noParameters];
}


class ChangeNaviBottomIndexEvent extends HomeEvent {
  final int index;

  const ChangeNaviBottomIndexEvent({required this.index});

  @override
  List<Object> get props => [index];
}
