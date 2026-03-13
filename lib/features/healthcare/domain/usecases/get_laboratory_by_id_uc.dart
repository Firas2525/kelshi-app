import 'package:either_dart/either.dart';
import 'package:equatable/equatable.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/core/utils/enums.dart';
import 'package:super_app/features/healthcare/data/models/laboratory_model.dart';
import '../../../../core/params/params_model.dart';
import '../../data/models/clinic_model.dart';
import '../../data/models/heaalthcare_model.dart';
import '../../data/models/hospital_model.dart';
import '../repository/base_healthcare_repo.dart';

class GetLaboratoryByIdUc
    extends BaseUseCase<LaboratoryModel, GetLaboratoryByIdParameters> {
  final BaseHealthcareRepo baseHealthcareRepo;

  GetLaboratoryByIdUc(this.baseHealthcareRepo);

  @override
  Future<Either<Failure, LaboratoryModel>> call(
      GetLaboratoryByIdParameters parameters) async {
    return await baseHealthcareRepo.getLaboratory(parameters);
  }
}

class GetLaboratoryByIdParameters extends Equatable {
  final String laboratoryId;

  const GetLaboratoryByIdParameters({
    required this.laboratoryId,
  });

  @override
  List<Object?> get props => [
      laboratoryId
      ];
}
