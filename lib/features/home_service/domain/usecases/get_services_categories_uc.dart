import 'package:either_dart/either.dart';
import 'package:super_app/features/home_service/data/models/service_category_model.dart';
import 'package:super_app/features/home_service/domain/repository/base_home_serv_repo.dart';

import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';

class GetServicesCategoriesUc
    extends BaseUseCase<List<ServiceCategoryModel>, NoParameters> {
  final BaseHomeServRepo baseHomeServRepo;

  GetServicesCategoriesUc(this.baseHomeServRepo);

  @override
  Future<Either<Failure, List<ServiceCategoryModel>>> call(
      NoParameters parameters) async {
    return await baseHomeServRepo.getServicesCategories(parameters);
  }
}
