import 'package:either_dart/either.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/healthcare/data/models/doctor_model.dart';
import '../../../../core/params/params_model.dart';
import '../../../../core/utils/enums.dart';
import '../repository/base_healthcare_repo.dart';

class GetDoctorsAndNursesUc
    extends BaseUseCase<List<DoctorModel>, GetDoctorsAndNursesParameters> {
  final BaseHealthcareRepo baseHealthcareRepo;

  GetDoctorsAndNursesUc(this.baseHealthcareRepo);

  @override
  Future<Either<Failure, List<DoctorModel>>> call(
      GetDoctorsAndNursesParameters parameters) async {
    return await baseHealthcareRepo.getDoctorsAndNurses(parameters);
  }
}

class GetDoctorsAndNursesParameters {
  final int? businessId;
  final ParamsModel? paramsModel;
  final String? maxDistance;
  final String? minDistance;
  final HealthcareType? healthcareType;

  GetDoctorsAndNursesParameters(
      {this.paramsModel,
      this.maxDistance,
      this.minDistance,
      this.healthcareType,
      this.businessId});

  isFilter() {
    return ((minDistance != null && maxDistance != null) ||
        paramsModel != null);
  }

  Map<String, String> toMap() {
    Map<String, String> filters = {};

    businessId != null
        ? filters.addAll({"business_id": businessId.toString()})
        : null;
    paramsModel?.cityID != null
        ? filters.addAll({
            "city_id": paramsModel?.cityID.toString() ?? "",
          })
        : null;
    (maxDistance!=null && maxDistance!="10000.0")?filters.addAll({ "radius_km": "$maxDistance"}):filters.addAll({ "radius_km": "0"});

    return filters;
  }
}
