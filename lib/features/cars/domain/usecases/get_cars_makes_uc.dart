import 'package:either_dart/either.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/cars/data/models/car_make_model.dart';
import 'package:super_app/features/cars/domain/repository/base_cars_repo.dart';

import '../../../../core/network/error/failure.dart';
import '../../data/models/car_model/car_color_model.dart';

class GetCarsMakesUc
    extends BaseUseCase<(List<CarMakeModel>, List<CarColorModel>), NoParameters> {
  final BaseCarsRepo baseCarsRepo;

  GetCarsMakesUc(this.baseCarsRepo);

  @override
  Future<Either<Failure, (List<CarMakeModel>, List<CarColorModel>)>> call(
      NoParameters parameters) async {
    return await baseCarsRepo.getCarsMakes(parameters);
  }
}
