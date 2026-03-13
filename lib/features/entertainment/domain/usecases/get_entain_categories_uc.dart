import 'package:either_dart/either.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/home_service/data/models/service_category_model.dart';

import '../../../../core/network/error/failure.dart';
import '../repository/base_entain_repo.dart';

class GetEntainCategoriesUc
    extends BaseUseCase<List<ServiceCategoryModel>, NoParameters> {
  final BaseEntainRepo baseEntainRepo;

  GetEntainCategoriesUc(this.baseEntainRepo);

  @override
  Future<Either<Failure, List<ServiceCategoryModel>>> call(
      NoParameters parameters) async {
    return await baseEntainRepo.getEntainCategories(parameters);
  }
}
