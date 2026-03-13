import 'package:either_dart/either.dart';
import 'package:super_app/features/cars/data/models/car_make_model.dart';

import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../../data/models/car_model/car_color_model.dart';
import '../../data/models/car_model/car_model.dart';
import '../usecases/get_cars_models_uc.dart';
import '../usecases/get_cars_uc.dart';
import '../usecases/inquiry_car_uc.dart';

abstract class BaseCarsRepo {
  Future<Either<Failure, (List<CarMakeModel>, List<CarColorModel>)>> getCarsMakes(
      NoParameters parameters);
  Future<Either<Failure, List<CarMakeModel>>> getCarsModels(
      GetCarsModelsParameters parameters);
  Future<Either<Failure, List<CarModel>>> getCars(GetCarsParameters parameters);
  Future<Either<Failure, void>> inquiryCar(InquiryCarParameters parameters);
}
