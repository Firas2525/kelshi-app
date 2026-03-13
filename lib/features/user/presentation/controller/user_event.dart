part of 'user_bloc.dart';

abstract class UserEvent extends Equatable {
  const UserEvent();

  @override
  List<Object> get props => [];
}

class LoginEvent extends UserEvent {
  final LoginParameters loginParameters;

  const LoginEvent({required this.loginParameters});
  @override
  List<Object> get props => [loginParameters];
}

class RegisterEvent extends UserEvent {
  final RegisterParameters registerParameters;

  const RegisterEvent({required this.registerParameters});
  @override
  List<Object> get props => [registerParameters];
}

class ForgotPassEvent extends UserEvent {
  final ForgotPassParameters forgotPassParameters;

  const ForgotPassEvent({required this.forgotPassParameters});
  @override
  List<Object> get props => [forgotPassParameters];
}

class VerifyOtpEvent extends UserEvent {
  final VerifyOtpParameters verifyOtpParameters;

  const VerifyOtpEvent({required this.verifyOtpParameters});
  @override
  List<Object> get props => [verifyOtpParameters];
}

class GetCitiesEvent extends UserEvent {
  final NoParameters noParameters;

  const GetCitiesEvent({required this.noParameters});
  @override
  List<Object> get props => [noParameters];
}
