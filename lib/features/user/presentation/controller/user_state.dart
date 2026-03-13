part of 'user_bloc.dart';

class UserState extends Equatable {
  final RequestState userRequestState;
  final RequestState forgotPassRequestState;
  final RequestState citiesRequestState;

  const UserState(
      {this.userRequestState = RequestState.loaded,
      this.forgotPassRequestState = RequestState.loaded,
      this.citiesRequestState = RequestState.loaded});

  UserState copyWith(
      {RequestState? userRequestState,
      RequestState? forgotPassRequestState,
      RequestState? citiesRequestState}) {
    return UserState(
        userRequestState: userRequestState ?? this.userRequestState,
        forgotPassRequestState:
            forgotPassRequestState ?? this.forgotPassRequestState,
        citiesRequestState: citiesRequestState ?? this.citiesRequestState);
  }

  @override
  List<Object> get props =>
      [userRequestState, forgotPassRequestState, citiesRequestState];
}
