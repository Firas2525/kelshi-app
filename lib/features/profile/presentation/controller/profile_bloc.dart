import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/profile/data/models/profile_model/profile_model.dart';
import 'package:super_app/features/profile/domain/usecases/get_cur_list_uc.dart';
import 'package:super_app/features/profile/domain/usecases/get_current_user_uc.dart';
import 'package:super_app/features/profile/domain/usecases/update_user_uc.dart';

import '../../../../core/utils/enums.dart';
import '../../domain/usecases/change_pass_uc.dart';
import '../../domain/usecases/save_leads_uc.dart';
import '../../domain/usecases/send_help_uc.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final GetCurrentUserUc getCurrentUserUc;
  final ChangePassUc changePassUc;
  final UpdateUserUc updateUserUc;
  final SendHelpUc sendHelpUc;
  final SaveLeadsUc saveLeadsUc;
  final GetCurListUc getCurListUc;
  ProfileBloc(this.getCurrentUserUc, this.changePassUc, this.updateUserUc,
      this.sendHelpUc, this.saveLeadsUc, this.getCurListUc)
      : super(ProfileState()) {
    on<GetCurrentUserEvent>(_getCurrentUser);
    on<ChangePassEvent>(_changePass);
    on<UpdateUserEvent>(_updateUser);
    on<SendHelpEvent>(_sendHelp);
    on<SaveLeadsEvent>(_saveLeads);
    on<GetCurListEvent>(_getCurList);
  }

  FutureOr<void> _getCurrentUser(
      GetCurrentUserEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(profileRequestState: RequestState.loading));
    final result = await getCurrentUserUc.call(event.noParameters);
    result.fold(
        (l) => emit(state.copyWith(profileRequestState: RequestState.error)),
        (r) => emit(state.copyWith(
            profileRequestState: RequestState.loaded, profileModel: r)));
  }

  FutureOr<void> _changePass(
      ChangePassEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(profileRequestState: RequestState.loading));
    final result = await changePassUc.call(event.changePassParameters);
    result.fold(
        (l) => emit(state.copyWith(profileRequestState: RequestState.error)),
        (r) => emit(state.copyWith(profileRequestState: RequestState.loaded)));
  }

  FutureOr<void> _updateUser(
      UpdateUserEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(profileRequestState: RequestState.loading));
    final result = await updateUserUc.call(event.updateUserParameters);
    result.fold(
        (l) => emit(state.copyWith(profileRequestState: RequestState.error)),
        (r) => emit(state.copyWith(
            profileRequestState: RequestState.loaded, profileModel: r)));
  }

  FutureOr<void> _sendHelp(
      SendHelpEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(profileRequestState: RequestState.loading));
    final result = await sendHelpUc.call(event.sendHelpParameters);
    result.fold(
        (l) => emit(state.copyWith(profileRequestState: RequestState.error)),
        (r) => emit(state.copyWith(profileRequestState: RequestState.loaded)));
  }

  FutureOr<void> _saveLeads(
      SaveLeadsEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(saveLeadsRequestState: RequestState.loading));
    final result = await saveLeadsUc.call(event.saveLeadsParameters);
    result.fold(
        (l) => emit(state.copyWith(saveLeadsRequestState: RequestState.error)),
        (r) =>
            emit(state.copyWith(saveLeadsRequestState: RequestState.loaded)));
  }

  FutureOr<void> _getCurList(
      GetCurListEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(profileRequestState: RequestState.loading));
    final result = await getCurListUc.call(event.noParameters);
    result.fold(
        (l) => emit(state.copyWith(profileRequestState: RequestState.error)),
        (r) => emit(state.copyWith(profileRequestState: RequestState.loaded)));
  }
}
