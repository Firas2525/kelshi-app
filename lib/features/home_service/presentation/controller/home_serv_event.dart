part of 'home_serv_bloc.dart';

abstract class HomeServEvent extends Equatable {
  const HomeServEvent();

  @override
  List<Object> get props => [];
}

class GetServicesCategoriesEvent extends HomeServEvent {
  final NoParameters noParameters;

  const GetServicesCategoriesEvent({required this.noParameters});
  @override
  List<Object> get props => [noParameters];
}

class GetSuggestedServicesEvent extends HomeServEvent {
  final NoParameters noParameters;

  const GetSuggestedServicesEvent({required this.noParameters});
  @override
  List<Object> get props => [noParameters];
}

class GetHomeServicesEvent extends HomeServEvent {
  final GetHomeServicesParameters getHomeServicesParameters;

  const GetHomeServicesEvent({required this.getHomeServicesParameters});
  @override
  List<Object> get props => [getHomeServicesParameters];
}

class BookHomeServEvent extends HomeServEvent {
  final BookParameters bookParameters;

  const BookHomeServEvent({required this.bookParameters});
  @override
  List<Object> get props => [bookParameters];
}

class AddHomeServiceReviewEvent extends HomeServEvent {
  final AddHomeServiceReviewParameters addHomeServiceReviewParameters;

  const AddHomeServiceReviewEvent(
      {required this.addHomeServiceReviewParameters});
  @override
  List<Object> get props => [addHomeServiceReviewParameters];
}

class GetServiceEvent extends HomeServEvent {
  final GetServiceParameters getServiceParameters;

  const GetServiceEvent({required this.getServiceParameters});
  @override
  List<Object> get props => [getServiceParameters];
}
