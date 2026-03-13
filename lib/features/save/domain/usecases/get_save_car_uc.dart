import 'package:either_dart/either.dart';
import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../../../cars/data/models/car_model/car_model.dart';
import '../repository/base_save_repo.dart';

class GetSaveCarUc extends BaseUseCase<List<CarModel>, NoParameters> {
  final BaseSaveRepo baseSaveRepo;

  GetSaveCarUc(this.baseSaveRepo);

  @override
  Future<Either<Failure, List<CarModel>>> call(NoParameters parameters) async {
    return await baseSaveRepo.getSaveCar(parameters);
  }
}
