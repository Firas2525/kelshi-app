import 'package:either_dart/either.dart';

import '../../../../core/general_models/home_service_model/g_model_service.dart';
import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../repository/base_home_serv_repo.dart';

class GetServiceUc extends BaseUseCase<GModelService, GetServiceParameters> {
  final BaseHomeServRepo baseHomeServRepo;

  GetServiceUc(this.baseHomeServRepo);

  @override
  Future<Either<Failure, GModelService>> call(
      GetServiceParameters parameters) async {
    return await baseHomeServRepo.getService(parameters);
  }
}

class GetServiceParameters {
  final int serviceID;

  GetServiceParameters({required this.serviceID});
}
