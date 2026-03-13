part of 'cars_bloc.dart';

class CarsState extends Equatable {
  final List<CarMakeModel> carMakes;
  final List<CarModel> cars;
  final List<CarColorModel> colors;
  final CarModel? car;
  final RequestState carsMakesRequestState;
  final RequestState carsRequestState;
  final RequestState carByIdRequestState;

  const CarsState({
    this.carMakes = const [],
    this.cars = const [],
    this.colors = const [],
    this.carsMakesRequestState = RequestState.loaded,
    this.carsRequestState = RequestState.loaded,
    this.car,
    this.carByIdRequestState = RequestState.loaded,
  });

  CarsState copyWith({
    List<CarMakeModel>? carMakes,
    List<CarModel>? cars,
    List<CarColorModel>? colors,
    RequestState? carsMakesRequestState,
    RequestState? carsRequestState,
    RequestState? carByIdRequestState,
    CarModel? car,
  }) {
    return CarsState(
        carMakes: carMakes ?? this.carMakes,
        cars: cars ?? this.cars,
        colors: colors ?? this.colors,
        carsMakesRequestState:
        carsMakesRequestState ?? this.carsMakesRequestState,
        carsRequestState: carsRequestState ?? this.carsRequestState,
        car: car??this.car,
        carByIdRequestState: carByIdRequestState??this.carByIdRequestState
    );
  }

  @override
  List<Object> get props =>
      [carMakes, cars, colors, carsMakesRequestState, carsRequestState,carByIdRequestState,car??""];
}
