
import 'package:either_dart/either.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../../data/models/radiology_model.dart';
import '../repository/base_healthcare_repo.dart';

class GetRadiologyByIdUc
    extends BaseUseCase<RadiologyModel, GetRadiologyByIdParameters> {
  final BaseHealthcareRepo baseHealthcareRepo;

  GetRadiologyByIdUc(this.baseHealthcareRepo);

  @override
  Future<Either<Failure, RadiologyModel>> call(
      GetRadiologyByIdParameters parameters) async {

    return baseHealthcareRepo.getRadiology(parameters);
  }
}

class GetRadiologyByIdParameters extends Equatable {
  final String radiologyId;

  const GetRadiologyByIdParameters({
    required this.radiologyId,
  });

  @override
  List<Object?> get props => [
    radiologyId
  ];
}
