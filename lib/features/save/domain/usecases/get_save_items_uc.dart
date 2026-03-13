import 'package:either_dart/either.dart';

import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../../../home/data/models/prop_model/prop_model.dart';
import '../../../salon/data/models/salon_model/salon_model.dart';
import '../repository/base_save_repo.dart';

class GetSaveItemsUc
    extends BaseUseCase<(List<PropModel>, List<SalonModel>), NoParameters> {
  final BaseSaveRepo baseSaveRepo;

  GetSaveItemsUc(this.baseSaveRepo);

  @override
  Future<Either<Failure, (List<PropModel>, List<SalonModel>)>> call(
      NoParameters parameters) async {
    return await baseSaveRepo.getSaveProp(parameters);
  }
}
