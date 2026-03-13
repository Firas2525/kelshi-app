part of 'start_bloc.dart';

abstract class StartEvent extends Equatable {
  const StartEvent();

  @override
  List<Object> get props => [];
}

class GetStartEvent extends StartEvent {

  const GetStartEvent();
  @override
  List<Object> get props => [];
}

class AddProviderEvent extends StartEvent {
  final AddProviderParameters addProviderParameters;
  const AddProviderEvent({required this.addProviderParameters});
  @override
  List<Object> get props => [];
}

class GetStartPropListEvent extends StartEvent {
  final GetPropParamters getPropParamters;

  const GetStartPropListEvent({required this.getPropParamters});
  @override
  List<Object> get props => [getPropParamters];
}

class GetStartSalonListEvent extends StartEvent {
  final GetSalonsParameters getSalonsParameters;

  const GetStartSalonListEvent({required this.getSalonsParameters});
  @override
  List<Object> get props => [getSalonsParameters];
}

class GetStartCarsListEvent extends StartEvent {
  final GetCarsParameters getCarsParameters;

  const GetStartCarsListEvent({required this.getCarsParameters});

  @override
  List<Object> get props => [getCarsParameters];
}

class GetHealthcareEvent extends StartEvent {
  final GetHealthcareParameters getHealthcareParameters;

  const GetHealthcareEvent({required this.getHealthcareParameters});

  @override
  List<Object> get props => [getHealthcareParameters];
}

class GetHomeServicesEvent extends StartEvent {
  final GetHomeServicesParameters getHomeServicesParameters;

  const GetHomeServicesEvent({required this.getHomeServicesParameters});

  @override
  List<Object> get props => [getHomeServicesParameters];
}

class GetCitiesRequested extends StartEvent {}
class GetCategoriesEvent extends StartEvent {}
