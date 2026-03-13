part of 'salon_bloc.dart';

abstract class SalonEvent extends Equatable {
  const SalonEvent();

  @override
  List<Object> get props => [];
}

class GetServicesSalonEvent extends SalonEvent {
  final GetServicesSalonParameters getServicesSalonParameters;

  const GetServicesSalonEvent({required this.getServicesSalonParameters});
  @override
  List<Object> get props => [getServicesSalonParameters];
}

class BookSalonEvent extends SalonEvent {
  final BookParameters bookSalonParameters;

  const BookSalonEvent({required this.bookSalonParameters});
  @override
  List<Object> get props => [bookSalonParameters];
}

class AddReviewEvent extends SalonEvent {
  final AddReviewParameters addReviewParameters;

  const AddReviewEvent({required this.addReviewParameters});
  @override
  List<Object> get props => [addReviewParameters];
}

class GetSalonCategoriesEvent extends SalonEvent {
  final GetSubCategoriesParameters getSubCategoriesParameters;

  const GetSalonCategoriesEvent({required this.getSubCategoriesParameters});
  @override
  List<Object> get props => [getSubCategoriesParameters];
}

class GetSalonByIdEvent extends SalonEvent {
  final GetBusinessByIdParameters getBusinessByIdParameters;

  const GetSalonByIdEvent({required this.getBusinessByIdParameters});
  @override
  List<Object> get props => [getBusinessByIdParameters];
}