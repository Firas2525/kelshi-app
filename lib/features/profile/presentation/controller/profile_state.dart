part of 'profile_bloc.dart';

class ProfileState extends Equatable {
  final ProfileModel profileModel;
  final RequestState saveLeadsRequestState;
  final RequestState profileRequestState;

  const ProfileState({
    this.profileModel = const ProfileModel(),
    this.saveLeadsRequestState = RequestState.loaded,
    this.profileRequestState = RequestState.loaded,
  });

  ProfileState copyWith({
    ProfileModel? profileModel,
    RequestState? saveLeadsRequestState,
    RequestState? profileRequestState,
  }) {
    return ProfileState(
      profileModel: profileModel ?? this.profileModel,
      saveLeadsRequestState:
          saveLeadsRequestState ?? this.saveLeadsRequestState,
      profileRequestState: profileRequestState ?? this.profileRequestState,
    );
  }

  @override
  List<Object> get props =>
      [profileModel, saveLeadsRequestState, profileRequestState];
}
