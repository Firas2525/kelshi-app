part of 'prop_bloc.dart';

abstract class PropEvent extends Equatable {
  const PropEvent();

  @override
  List<Object> get props => [];
}

class GetPropDetailEvent extends PropEvent {
  final GetPropDetailParameters getPropDetailParameters;

  const GetPropDetailEvent({required this.getPropDetailParameters});
  @override
  List<Object> get props => [getPropDetailParameters];
}

class GetPropListAgentEvent extends PropEvent {
  final GetPropParamters getPropParamters;

  const GetPropListAgentEvent({required this.getPropParamters});
  @override
  List<Object> get props => [getPropParamters];
}

class GetAgentListEvent extends PropEvent {
  final GetAgentListParameters getAgentListParameters;

  const GetAgentListEvent({required this.getAgentListParameters});
  @override
  List<Object> get props => [getAgentListParameters];
}
