import 'package:either_dart/either.dart';
import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../../../home/data/models/prop_model/sub_category.dart';
import '../repository/base_filters_repo.dart';

class GetSubCategoriesUc
    extends BaseUseCase<List<SubCategory>, GetSubCategoriesParameters> {
  final BaseFiltersRepo baseFiltersRepo;

  GetSubCategoriesUc(this.baseFiltersRepo);

  @override
  Future<Either<Failure, List<SubCategory>>> call(
      GetSubCategoriesParameters parameters) async {
    return baseFiltersRepo.getSubCategories(parameters);
  }
}

class GetSubCategoriesParameters {
  final int categoryID;

  GetSubCategoriesParameters({required this.categoryID});
}
