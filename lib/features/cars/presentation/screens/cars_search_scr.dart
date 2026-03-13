import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/core/utils/enums.dart';
import 'package:super_app/features/cars/data/models/car_make_model.dart';
import 'package:super_app/features/cars/domain/usecases/get_cars_models_uc.dart';
import 'package:super_app/features/cars/domain/usecases/get_cars_uc.dart';
import 'package:super_app/features/cars/presentation/controller/cars_bloc.dart';
import 'package:super_app/features/cars/presentation/widgets/cars_search_body.dart';

import '../../../../core/services/services_locator.dart';

class CarsSearchScr extends StatelessWidget {
  const CarsSearchScr({super.key});
  static const route = '/CarsSearchScr';

  @override
  Widget build(BuildContext context) {
    final data =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    CarsSearchArgu carsSearchArgu =
        CarsSearchArgu(carMakeModel: CarMakeModel());
    if (data != null) {
      carsSearchArgu = CarsSearchArgu.fromArgu(data);
    }

    return BlocProvider(
      create: (context) => sl<CarsBloc>()
        ..add(GetCarsModelsEvent(
            getCarsModelsParameters: GetCarsModelsParameters(
                carMakeID: carsSearchArgu.carMakeModel.id ?? -1)))
        ..add(GetCarsEvent(
            getCarsParameters: GetCarsParameters(
                makeID: carsSearchArgu.carMakeModel.id?.toString()))),
      child: BlocBuilder<CarsBloc, CarsState>(builder: (context, state) {
        return CarsSearchBody(
            carMakeModel: carsSearchArgu.carMakeModel,
            colors: state.colors,
            modelsLoading: state.carsMakesRequestState == RequestState.loading,
            cars: state.cars,
            carsLoading: state.carsRequestState == RequestState.loading,
            models: state.carMakes);
      }),
    );
  }
}

class CarsSearchArgu {
  final CarMakeModel carMakeModel;

  CarsSearchArgu({required this.carMakeModel});

  Map<String, dynamic> toArgu() => {'carMakeModel': carMakeModel};

  factory CarsSearchArgu.fromArgu(Map<String, dynamic> argu) {
    return CarsSearchArgu(carMakeModel: argu['carMakeModel']);
  }
}
