import 'package:either_dart/either.dart';
import '../../../../core/general_models/home_service_model/g_model_service.dart';
import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../repository/base_salon_repo.dart';

class GetServicesSalonUc
    extends BaseUseCase<List<GModelService>, GetServicesSalonParameters> {
  final BaseSalonRepo baseSalonRepo;

  GetServicesSalonUc(this.baseSalonRepo);

  @override
  Future<Either<Failure, List<GModelService>>> call(
      GetServicesSalonParameters parameters) async {
    return await baseSalonRepo.getServicesSalon(parameters);
  }
}

class GetServicesSalonParameters {
  final int businessID;

  GetServicesSalonParameters({required this.businessID});
}
