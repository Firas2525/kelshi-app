import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/user/domain/usecases/forgot_pass_uc.dart';
import 'package:super_app/features/user/domain/usecases/get_cities_uc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/features/user/domain/usecases/register_uc.dart';
import 'package:super_app/features/user/domain/usecases/verify_otp_uc.dart';
import '../../../../core/utils/enums.dart';
import '../../domain/usecases/login_uc.dart';

part 'user_event.dart';
part 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final GetCitiesUc getCitiesUc;
  final RegisterUc registerUc;
  final LoginUc loginUc;
  final ForgotPassUc forgotPassUc;
  final VerifyOtpUc verifyOtpUc;

  UserBloc(this.getCitiesUc, this.registerUc, this.loginUc, this.forgotPassUc,
      this.verifyOtpUc)
      : super(UserState()) {
    on<LoginEvent>(_login);
    on<RegisterEvent>(_register);
    on<GetCitiesEvent>(_getCities);
    on<ForgotPassEvent>(_forgotPass);
    on<VerifyOtpEvent>(_verifyOtp);
  }

  FutureOr<void> _login(LoginEvent event, Emitter<UserState> emit) async {
    emit(state.copyWith(userRequestState: RequestState.loading));
    final result = await loginUc.call(event.loginParameters);
    result.fold(
        (l) => emit(state.copyWith(userRequestState: RequestState.error)),
        (r) => emit(state.copyWith(userRequestState: RequestState.loaded)));
  }

  FutureOr<void> _register(RegisterEvent event, Emitter<UserState> emit) async {
    emit(state.copyWith(userRequestState: RequestState.loading));
    final result = await registerUc.call(event.registerParameters);
    result.fold(
        (l) => emit(state.copyWith(userRequestState: RequestState.error)),
        (r) => emit(state.copyWith(userRequestState: RequestState.loaded)));
  }

  FutureOr<void> _forgotPass(
      ForgotPassEvent event, Emitter<UserState> emit) async {
    emit(state.copyWith(forgotPassRequestState: RequestState.loading));
    final result = await forgotPassUc.call(event.forgotPassParameters);
    result.fold(
        (l) => emit(state.copyWith(forgotPassRequestState: RequestState.error)),
        (r) =>
            emit(state.copyWith(forgotPassRequestState: RequestState.loaded)));
  }

  FutureOr<void> _getCities(
      GetCitiesEvent event, Emitter<UserState> emit) async {
    emit(state.copyWith(citiesRequestState: RequestState.loading));
    final result = await getCitiesUc.call(event.noParameters);
    result.fold(
        (l) => emit(state.copyWith(citiesRequestState: RequestState.error)),
        (r) => emit(state.copyWith(citiesRequestState: RequestState.loaded)));
  }

  FutureOr<void> _verifyOtp(
      VerifyOtpEvent event, Emitter<UserState> emit) async {
    emit(state.copyWith(userRequestState: RequestState.loading));
    final result = await verifyOtpUc.call(event.verifyOtpParameters);
    result.fold(
        (l) => emit(state.copyWith(userRequestState: RequestState.error)),
        (r) => emit(state.copyWith(userRequestState: RequestState.loaded)));
  }
}
