import 'package:either_dart/either.dart';
import 'package:equatable/equatable.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/core/utils/enums.dart';
import 'package:super_app/features/healthcare/data/models/radiology_model.dart';
import 'package:super_app/features/healthcare/data/models/radiology_model.dart';
import '../../../../core/params/params_model.dart';
import '../../data/models/clinic_model.dart';
import '../../data/models/heaalthcare_model.dart';
import '../repository/base_healthcare_repo.dart';

class GetRadiologyUc
    extends BaseUseCase<(List<RadiologyModel>, bool), GetRadiologyParameters> {
  final BaseHealthcareRepo baseHealthcareRepo;

  GetRadiologyUc(this.baseHealthcareRepo);

  @override
  Future<Either<Failure, (List<RadiologyModel>, bool)>> call(
      GetRadiologyParameters parameters) async {
    return await baseHealthcareRepo.getRadiologies(parameters);
  }
}

class GetRadiologyParameters extends Equatable {
  final ParamsModel paramsModel;
  final String? subCategoryId;
  final HealthcareType? healthcareType;
  final bool? isFilterType;

  const GetRadiologyParameters({
    this.subCategoryId,
    this.healthcareType,
    this.isFilterType,
    required this.paramsModel,
  });

  Map<String, String> toMap() {
    Map<String, String> filters = {};
    filters.addAll({"page": paramsModel.page.toString()});
    /* if (subCategoryId != null) {
      filters.addAll({"subcategory_id": subCategoryId.toString()});
    }*/

    if (paramsModel.cityID != null) {
      filters.addAll({"city_id": paramsModel.cityID.toString()});
    }

    if (paramsModel.keyword != null) {
      filters.addAll({"search": paramsModel.keyword.toString()});
    }
    /* (maxDistance!=null && maxDistance!="200.0")?filters.addAll({ "radius_km": "$maxDistance"}):filters.addAll({ "radius_km": "0"});
    */
    print(filters);
    // filters.addAll({"radius_km": "0"});
    return filters;
  }

  /// ✅ copyWith الجديدة
  GetRadiologyParameters copyWith(
      {ParamsModel? paramsModel,
      String? subCategoryId,
      String? maxDistance,
      String? minDistance,
      HealthcareType? healthcareType,
      bool? isFilterType}) {
    return GetRadiologyParameters(
        paramsModel: paramsModel ?? this.paramsModel,
        subCategoryId: subCategoryId ?? this.subCategoryId,
        healthcareType: healthcareType ?? this.healthcareType,
        isFilterType: isFilterType ?? this.isFilterType);
  }

  @override
  List<Object?> get props => [
        subCategoryId,
        paramsModel,
        healthcareType,
      ];
}
