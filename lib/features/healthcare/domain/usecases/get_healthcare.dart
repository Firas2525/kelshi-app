import 'package:either_dart/either.dart';
import 'package:equatable/equatable.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/core/utils/enums.dart';
import '../../../../core/params/params_model.dart';
import '../../data/models/heaalthcare_model.dart';
import '../repository/base_healthcare_repo.dart';

class GetHealthcareUc
    extends BaseUseCase<HealthcareModel, GetHealthcareParameters> {
  final BaseHealthcareRepo baseHealthcareRepo;

  GetHealthcareUc(this.baseHealthcareRepo);

  @override
  Future<Either<Failure, HealthcareModel>> call(
      GetHealthcareParameters parameters) async {
    return await baseHealthcareRepo.getHealthcare(parameters);
  }
}

class GetHealthcareParameters extends Equatable {
  final ParamsModel? paramsModel;
  final String? subCategoryId;
  final String? maxDistance;
  final String? minDistance;
  final HealthcareType? healthcareType;

  const GetHealthcareParameters({
    this.subCategoryId,
    this.maxDistance,
    this.minDistance,
    this.healthcareType,
    this.paramsModel,});

  isFilter() {
    return (subCategoryId != null ||
        (minDistance != null && maxDistance != null) || paramsModel != null);
  }

  Map<String,String> toMap() {
    print("maxxxxx");
    print(maxDistance);
    Map<String,String> filters = {"category_id":"2"};
    healthcareType==HealthcareType.pharmacy?filters.addAll({ "type": "pharmacy"}):null;
    healthcareType==HealthcareType.clinic?filters.addAll({ "type": "clinic"}):null;
    subCategoryId != null ? filters.addAll({ "subcategory_id": subCategoryId.toString()}):null;
    paramsModel?.cityID != null ? filters.addAll({"city_id": paramsModel?.cityID.toString()??"",}):null;
    /*minDistance != null ? filters.addAll({ "min_distance": minDistance.toString()}):null;
    maxDistance != null ? filters.addAll({ "max_distance": maxDistance.toString()}):null;*/

    (maxDistance!=null && maxDistance!="10000.0")?filters.addAll({ "radius_km": "$maxDistance"}):filters.addAll({ "radius_km": "0"});
   print(filters);
    return filters;
  }

  @override
  List<Object?> get props =>
      [
        subCategoryId,
        maxDistance,
        minDistance,
        paramsModel,
      ];
}
