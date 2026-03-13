import 'package:either_dart/either.dart';

import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../../data/models/car_make_model.dart';
import '../repository/base_cars_repo.dart';

class GetCarsModelsUc
    extends BaseUseCase<List<CarMakeModel>, GetCarsModelsParameters> {
  final BaseCarsRepo baseCarsRepo;

  GetCarsModelsUc(this.baseCarsRepo);

  @override
  Future<Either<Failure, List<CarMakeModel>>> call(
      GetCarsModelsParameters parameters) async {
    return await baseCarsRepo.getCarsModels(parameters);
  }
}

class GetCarsModelsParameters {
  final int carMakeID;

  Map<String, String> toParams() => {'make_id': carMakeID.toString()};

  GetCarsModelsParameters({required this.carMakeID});
}
