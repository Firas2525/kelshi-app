import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/booked_appointments/data/models/appoint_model/appoint_model.dart';
import 'package:super_app/features/booked_appointments/domain/usecases/get_appoint_list_uc.dart';

import '../../../../core/utils/enums.dart';
import '../../domain/usecases/decline_appoint_uc.dart';

part 'appoint_event.dart';
part 'appoint_state.dart';

class AppointBloc extends Bloc<AppointEvent, AppointState> {
  final GetAppointListUc getAppointListUc;
  final DeclineAppointUc declineAppointUc;
  AppointBloc(this.getAppointListUc, this.declineAppointUc)
      : super(AppointState()) {
    on<GetAppointListEvent>(_getAppointList);
    on<DeclineAppointEvent>(_declineAppoint);
  }

  FutureOr<void> _getAppointList(
      GetAppointListEvent event, Emitter<AppointState> emit) async {
    emit(state.copyWith(appointRequestState: RequestState.loading));
    final result = await getAppointListUc.call(event.noParameters);
    print(result.right);
    result.fold(
        (l) => emit(state.copyWith(appointRequestState: RequestState.error)),
        (r) => emit(state.copyWith(
            appointRequestState: RequestState.loaded, appointList: r)));
  }

  FutureOr<void> _declineAppoint(
      DeclineAppointEvent event, Emitter<AppointState> emit) async {
    emit(state.copyWith(
        declineRequestState: RequestState.loading,
        declineAppointID: event.declineAppointParameters.appointID));
    final result = await declineAppointUc.call(event.declineAppointParameters);
    result.fold(
        (l) => emit(state.copyWith(
            declineRequestState: RequestState.error, declineAppointID: -1)),
        (r) => emit(state.copyWith(
            declineRequestState: RequestState.loaded, declineAppointID: -1)));
  }
}
