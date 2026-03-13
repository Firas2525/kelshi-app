part of 'profile_bloc.dart';

abstract class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object> get props => [];
}

class GetCurrentUserEvent extends ProfileEvent {
  final NoParameters noParameters;

  const GetCurrentUserEvent({required this.noParameters});
  @override
  List<Object> get props => [noParameters];
}

class UpdateUserEvent extends ProfileEvent {
  final UpdateUserParameters updateUserParameters;

  const UpdateUserEvent({required this.updateUserParameters});
  @override
  List<Object> get props => [updateUserParameters];
}

class ChangePassEvent extends ProfileEvent {
  final ChangePassParameters changePassParameters;

  const ChangePassEvent({required this.changePassParameters});
  @override
  List<Object> get props => [changePassParameters];
}

class SendHelpEvent extends ProfileEvent {
  final SendHelpParameters sendHelpParameters;

  const SendHelpEvent({required this.sendHelpParameters});
  @override
  List<Object> get props => [sendHelpParameters];
}

class SaveLeadsEvent extends ProfileEvent {
  final SaveLeadsParameters saveLeadsParameters;

  const SaveLeadsEvent({required this.saveLeadsParameters});
  @override
  List<Object> get props => [saveLeadsParameters];
}

class GetCurListEvent extends ProfileEvent {
  final NoParameters noParameters;

  const GetCurListEvent({required this.noParameters});
  @override
  List<Object> get props => [noParameters];
}
