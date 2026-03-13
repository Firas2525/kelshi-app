import 'package:either_dart/either.dart';
import 'package:equatable/equatable.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/core/utils/enums.dart';
import 'package:super_app/features/healthcare/data/models/pharmacy_model.dart';
import 'package:super_app/features/healthcare/data/models/pharmacy_model.dart';
import '../../../../core/params/params_model.dart';
import '../../data/models/heaalthcare_model.dart';
import '../repository/base_healthcare_repo.dart';

class GetPharmaciesUc
    extends BaseUseCase<(List<PharmacyModel>, bool), GetPharmaciesParameters> {
  final BaseHealthcareRepo baseHealthcareRepo;

  GetPharmaciesUc(this.baseHealthcareRepo);

  @override
  Future<Either<Failure, (List<PharmacyModel>, bool)>> call(
      GetPharmaciesParameters parameters) async {
    return await baseHealthcareRepo.getPharmacies(parameters);
  }
}

class GetPharmaciesParameters extends Equatable {
  final ParamsModel paramsModel;
  final String? subCategoryId;
  final HealthcareType? healthcareType;
  final bool? isFilterType;

  const GetPharmaciesParameters({
    this.subCategoryId,
    this.healthcareType,
    this.isFilterType,
    required this.paramsModel,});


  Map<String,String> toMap() {
    Map<String,String> filters = {"category_id":"2","type":"pharmacy"};
    filters.addAll({"page":paramsModel.page.toString()});
    subCategoryId != null ? filters.addAll({ "subcategory_id": subCategoryId.toString()}):null;
    paramsModel.cityID != null ? filters.addAll({"city_id": paramsModel.cityID.toString()??"",}):null;
    paramsModel.keyword != null ? filters.addAll({"keyword": paramsModel.keyword.toString()??"",}):null;
    filters.addAll({ "radius_km": "0"});
    (paramsModel.maxDistance!=-1)?filters.addAll({ "radius_km": "${paramsModel.maxDistance}"}):filters.addAll({ "radius_km": "0"});
   print(filters);
    return filters;
  }

  GetPharmaciesParameters copyWith({
    ParamsModel? paramsModel,
    String? subCategoryId,
    HealthcareType? healthcareType,
    bool? isFilterType,
  }) {
    return GetPharmaciesParameters(
      paramsModel: paramsModel ?? this.paramsModel,
      subCategoryId: subCategoryId ?? this.subCategoryId,
      healthcareType: healthcareType ?? this.healthcareType,
      isFilterType: isFilterType ?? this.isFilterType,
    );
  }


  @override
  List<Object?> get props =>
      [
        subCategoryId,
        paramsModel,
        isFilterType
      ];
}
