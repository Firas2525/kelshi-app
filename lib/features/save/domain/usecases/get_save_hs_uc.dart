import 'package:either_dart/either.dart';
import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../../../../core/general_models/home_service_model/g_model_service.dart';
import '../repository/base_save_repo.dart';

class GetSaveHsUc extends BaseUseCase<List<GModelService>, NoParameters> {
  final BaseSaveRepo baseSaveRepo;

  GetSaveHsUc(this.baseSaveRepo);

  @override
  Future<Either<Failure, List<GModelService>>> call(
      NoParameters parameters) async {
    return await baseSaveRepo.getSaveHs(parameters);
  }
}
