import 'package:either_dart/either.dart';
import 'package:super_app/features/cars/data/models/car_model/car_model.dart';
import 'package:super_app/features/salon/data/models/salon_model/salon_model.dart';

import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../../../home/data/models/prop_model/prop_model.dart';
import '../../../../core/general_models/home_service_model/g_model_service.dart';
import '../usecases/save_car_uc.dart';
import '../usecases/save_hs_uc.dart';
import '../usecases/save_prop_uc.dart';
import '../usecases/save_salon_uc.dart';

abstract class BaseSaveRepo {
  //save prop
  Future<Either<Failure, List<PropModel>>> saveProp(
      SavePropParameters parameters);
  Future<Either<Failure, (List<PropModel>, List<SalonModel>)>> getSaveProp(
      NoParameters parameters);

  //save car
  Future<Either<Failure, List<CarModel>>> getSaveCar(NoParameters parameters);
  Future<Either<Failure, List<CarModel>>> saveCar(SaveCarParameters parameters);

  //save salon
  Future<Either<Failure, List<SalonModel>>> saveSalon(
      SaveSalonParameters parameters);

  //save home services
  Future<Either<Failure, List<GModelService>>> getSaveHs(
      NoParameters parameters);
  Future<Either<Failure, List<GModelService>>> saveHs(
      SaveHsParameters parameters);
}
