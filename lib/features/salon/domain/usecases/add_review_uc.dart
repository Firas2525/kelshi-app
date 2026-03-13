import 'package:either_dart/either.dart';

import '../../../../core/general_models/home_service_model/g_model_service.dart';
import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../repository/base_salon_repo.dart';

class AddReviewUc extends BaseUseCase<List<GModelService>, AddReviewParameters> {
  final BaseSalonRepo baseSalonRepo;

  AddReviewUc(this.baseSalonRepo);

  @override
  Future<Either<Failure, List<GModelService>>> call(
      AddReviewParameters parameters) async {
    return await baseSalonRepo.addReview(parameters);
  }
}

class AddReviewParameters {
  final int rate;
  final String review;
  final int businessID;
  final String type;

  Map<String, String> toFields() => {
        'reviewable_type': type,
        'reviewable_id': businessID.toString(),
        'rate': rate.toString(),
        'review': review
      };

  AddReviewParameters(
      {required this.rate,
      required this.review,
      required this.businessID,
      required this.type});
}
