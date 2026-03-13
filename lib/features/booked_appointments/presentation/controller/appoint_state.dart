part of 'appoint_bloc.dart';

class AppointState extends Equatable {
  final List<AppointModel> appointList;
  final int declineAppointID;
  final RequestState declineRequestState;
  final RequestState appointRequestState;

  const AppointState({
    this.appointList = const [],
    this.declineAppointID = -1,
    this.declineRequestState = RequestState.loaded,
    this.appointRequestState = RequestState.loaded,
  });

  AppointState copyWith({
    List<AppointModel>? appointList,
    int? declineAppointID,
    RequestState? declineRequestState,
    RequestState? appointRequestState,
  }) {
    return AppointState(
      appointList: appointList ?? this.appointList,
      declineAppointID: declineAppointID ?? this.declineAppointID,
      declineRequestState: declineRequestState ?? this.declineRequestState,
      appointRequestState: appointRequestState ?? this.appointRequestState,
    );
  }

  @override
  List<Object> get props =>
      [appointList, declineAppointID, declineRequestState, appointRequestState];
}
