import 'package:either_dart/either.dart';
import 'package:super_app/features/home_service/domain/repository/base_home_serv_repo.dart';

import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../../../../core/general_models/home_service_model/g_model_service.dart';

class AddHomeServiceReviewUc
    extends BaseUseCase<GModelService, AddHomeServiceReviewParameters> {
  final BaseHomeServRepo baseHomeServRepo;

  AddHomeServiceReviewUc(this.baseHomeServRepo);

  @override
  Future<Either<Failure, GModelService>> call(
      AddHomeServiceReviewParameters parameters) async {
    return await baseHomeServRepo.addHomeServiceReview(parameters);
  }
}

class AddHomeServiceReviewParameters {
  final int serviceID;
  final int rate;
  final String review;

  Map<String, String> toFields() => {
        'service_id': serviceID.toString(),
        'rate': rate.toString(),
        'review': review
      };

  AddHomeServiceReviewParameters(
      {required this.serviceID, required this.rate, required this.review});
}
