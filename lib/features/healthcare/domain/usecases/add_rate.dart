import 'package:either_dart/either.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/healthcare/data/models/clinic_model.dart';
import 'package:super_app/features/healthcare/data/models/doctor_model.dart';
import 'package:super_app/features/healthcare/data/models/doctor_model.dart';
import '../repository/base_healthcare_repo.dart';

class AddRateUc extends BaseUseCase<void, AddRateParameters > {
  final BaseHealthcareRepo baseHealthcareRepo;

  AddRateUc(this.baseHealthcareRepo);

  @override
  Future<Either<Failure, void>> call(AddRateParameters parameters) async {
    return await baseHealthcareRepo.addReview(parameters);
  }
}

class AddRateParameters {
  final String reviewableType;
  final String reviewableId;
  final String rate;
  final String review;

  AddRateParameters({required this.reviewableType, required this.reviewableId, required this.rate, required this.review});

  Map<String, String> toFields() =>reviewableType=="radiology"? {
    "radiology_id":reviewableId,
    "rate":rate,
    "review":review,
  }:
  reviewableType=="laboratory"? {
    "laboratory_id":reviewableId,
    "rate":rate,
    "feedback":review,
  }:
  {
    'reviewable_type': reviewableType,
    "reviewable_id":reviewableId,
    "rate":rate,
    "review":review,
  };
}