import 'package:either_dart/either.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/healthcare/data/models/clinic_model.dart';
import 'package:super_app/features/healthcare/data/models/doctor_model.dart';
import 'package:super_app/features/healthcare/data/models/doctor_model.dart';
import '../../../../core/params/params_model.dart';
import '../../../../core/utils/enums.dart';
import '../repository/base_healthcare_repo.dart';

class GetNursesUc
    extends BaseUseCase<(List<DoctorModel>, bool), GetNursesParameters> {
  final BaseHealthcareRepo baseHealthcareRepo;

  GetNursesUc(this.baseHealthcareRepo);

  @override
  Future<Either<Failure, (List<DoctorModel>, bool)>> call(
      GetNursesParameters parameters) async {
    return await baseHealthcareRepo.getNurses(parameters);
  }
}

class GetNursesParameters {
  final int? businessId;
  final ParamsModel paramsModel;
  final HealthcareType? healthcareType;
  final bool? isFilterType;

  const GetNursesParameters(
      {required this.paramsModel,
      this.healthcareType,
      this.businessId,
      this.isFilterType});

  GetNursesParameters copyWith(
      {int? businessId,
      ParamsModel? paramsModel,
      HealthcareType? healthcareType,
      bool? isFilterType}) {
    return GetNursesParameters(
        businessId: businessId ?? this.businessId,
        paramsModel: paramsModel ?? this.paramsModel,
        healthcareType: healthcareType ?? this.healthcareType,
        isFilterType: isFilterType ?? this.isFilterType);
  }

  Map<String, String> toMap() {
    Map<String, String> filters = {"type": "nurse"};
    filters.addAll({"page":paramsModel.page.toString()});

    businessId != null
        ? filters.addAll({"business_id": businessId.toString()})
        : null;

    paramsModel.keyword != null ? filters.addAll({"keyword": paramsModel.keyword.toString()??"",}):null;
    paramsModel.cityID != null
        ? filters.addAll({
            "city_id": paramsModel.cityID.toString() ?? "",
          })
        : null;
    (paramsModel.maxDistance!=-1)?filters.addAll({ "radius_km": "${paramsModel.maxDistance}"}):filters.addAll({ "radius_km": "0"});
    print(filters);
    return filters;
  }
}
