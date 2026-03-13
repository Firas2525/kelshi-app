import 'package:either_dart/either.dart';
import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../../../../core/general_models/home_service_model/g_model_service.dart';
import '../repository/base_home_serv_repo.dart';

class GetSuggestedServicesUc
    extends BaseUseCase<List<GModelService>, NoParameters> {
  final BaseHomeServRepo baseHomeServRepo;

  GetSuggestedServicesUc(this.baseHomeServRepo);

  @override
  Future<Either<Failure, List<GModelService>>> call(
      NoParameters parameters) async {
    return await baseHomeServRepo.getSuggestedServices(parameters);
  }
}
