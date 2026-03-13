part of 'appoint_bloc.dart';

abstract class AppointEvent extends Equatable {
  const AppointEvent();

  @override
  List<Object> get props => [];
}

class GetAppointListEvent extends AppointEvent {
  final NoParameters noParameters;

  const GetAppointListEvent({required this.noParameters});
  @override
  List<Object> get props => [noParameters];
}

class DeclineAppointEvent extends AppointEvent {
  final DeclineAppointParameters declineAppointParameters;

  const DeclineAppointEvent({required this.declineAppointParameters});
  @override
  List<Object> get props => [declineAppointParameters];
}
