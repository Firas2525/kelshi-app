part of 'cars_bloc.dart';

abstract class CarsEvent extends Equatable {
  const CarsEvent();

  @override
  List<Object> get props => [];
}

class GetCarsCitiesEvent extends CarsEvent {
  final NoParameters noParameters;

  const GetCarsCitiesEvent({required this.noParameters});
  @override
  List<Object> get props => [noParameters];
}

class GetCarsMakesEvent extends CarsEvent {
  final NoParameters noParameters;

  const GetCarsMakesEvent({required this.noParameters});
  @override
  List<Object> get props => [noParameters];
}

class GetCarsModelsEvent extends CarsEvent {
  final GetCarsModelsParameters getCarsModelsParameters;

  const GetCarsModelsEvent({required this.getCarsModelsParameters});
  @override
  List<Object> get props => [getCarsModelsParameters];
}

class GetCarsEvent extends CarsEvent {
  final GetCarsParameters getCarsParameters;

  const GetCarsEvent({required this.getCarsParameters});
  @override
  List<Object> get props => [getCarsParameters];
}

class InquiryCarEvent extends CarsEvent {
  final InquiryCarParameters inquiryCarParameters;

  const InquiryCarEvent({required this.inquiryCarParameters});
  @override
  List<Object> get props => [inquiryCarParameters];
}


class GetCarByIdEvent extends CarsEvent {
  final GetBusinessByIdParameters getBusinessByIdParameters;

  const GetCarByIdEvent({required this.getBusinessByIdParameters});
  @override
  List<Object> get props => [getBusinessByIdParameters];
}