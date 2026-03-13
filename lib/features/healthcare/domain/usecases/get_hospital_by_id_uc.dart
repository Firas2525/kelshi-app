import 'package:either_dart/either.dart';
import 'package:equatable/equatable.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/core/utils/enums.dart';
import '../../../../core/params/params_model.dart';
import '../../data/models/clinic_model.dart';
import '../../data/models/heaalthcare_model.dart';
import '../../data/models/hospital_model.dart';
import '../repository/base_healthcare_repo.dart';

class GetHospitalByIdUc
    extends BaseUseCase<Hospital, GetHospitalParameters> {
  final BaseHealthcareRepo baseHealthcareRepo;

  GetHospitalByIdUc(this.baseHealthcareRepo);

  @override
  Future<Either<Failure, Hospital>> call(
      GetHospitalParameters parameters) async {
    return await baseHealthcareRepo.getHospital(parameters);
  }
}

class GetHospitalParameters extends Equatable {
  final String hospitalId;

  const GetHospitalParameters({
    required this.hospitalId,
  });

  @override
  List<Object?> get props => [
      hospitalId
      ];
}
