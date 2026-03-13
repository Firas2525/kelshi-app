import 'package:either_dart/either.dart';
import 'package:equatable/equatable.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/core/utils/enums.dart';
import 'package:super_app/features/healthcare/data/models/laboratory_model.dart';
import 'package:super_app/features/healthcare/data/models/laboratory_model.dart';
import 'package:super_app/features/healthcare/data/models/laboratory_model.dart';
import '../../../../core/params/params_model.dart';
import '../../data/models/clinic_model.dart';
import '../../data/models/heaalthcare_model.dart';
import '../repository/base_healthcare_repo.dart';

class GetLaboratoryUc
    extends BaseUseCase<(List<LaboratoryModel>, bool), GetLaboratoryParameters> {
  final BaseHealthcareRepo baseHealthcareRepo;

  GetLaboratoryUc(this.baseHealthcareRepo);

  @override
  Future<Either<Failure, (List<LaboratoryModel>, bool)>> call(
      GetLaboratoryParameters parameters) async {
    return await baseHealthcareRepo.getLaboratories(parameters);
  }
}

class GetLaboratoryParameters extends Equatable {
  final ParamsModel paramsModel;
  final String? subCategoryId;
  final HealthcareType? healthcareType;
  final bool? isFilterType;

  const GetLaboratoryParameters({
    this.subCategoryId,
    this.healthcareType,
    this.isFilterType,
    required this.paramsModel,
  });

  Map<String, String> toMap() {
    Map<String, String> filters = {};
    filters.addAll({"page": paramsModel.page.toString()});


    if (paramsModel.cityID != null) {
      filters.addAll({"city_id": paramsModel.cityID.toString()});
    }

    if (paramsModel.keyword != null) {
      filters.addAll({"search": paramsModel.keyword.toString()});
    }

    print(filters);

    return filters;
  }

  /// ✅ copyWith الجديدة
  GetLaboratoryParameters copyWith(
      {ParamsModel? paramsModel,
      String? subCategoryId,
      String? maxDistance,
      String? minDistance,
      HealthcareType? healthcareType,
      bool? isFilterType}) {
    return GetLaboratoryParameters(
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
