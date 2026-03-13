import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/core/utils/enums.dart';
import '../../../../core/services/services_locator.dart';
import '../controller/cars_bloc.dart';
import '../widgets/cars_widgets/cars_body.dart';

class CarsScr extends StatelessWidget {
  const CarsScr({super.key, this.initialKeyword});

  static const route = '/CarsScr';

  final String? initialKeyword;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<CarsBloc>(),
      child: BlocBuilder<CarsBloc, CarsState>(builder: (context, state) {
        return CarsBody(
          carsMakes: state.carMakes,
          cars: state.cars,
          colors: state.colors,
          carsMakesLoading: state.carsMakesRequestState == RequestState.loading,
          carsLoading: state.carsRequestState == RequestState.loading,
          initialKeyword: initialKeyword,
        );
      }),
    );
  }
}
