import 'package:either_dart/either.dart';
import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../../data/models/category_model.dart';
import '../repository/base_home_repo.dart';

class GetCategoriesUc
    extends BaseUseCase<Map<String, List<CategoryModel>>, NoParameters> {
  final BaseHomeRepo baseHomeRepo;

  GetCategoriesUc(this.baseHomeRepo);

  @override
  Future<Either<Failure, Map<String, List<CategoryModel>>>> call(
      NoParameters parameters) async {
    return await baseHomeRepo.getCategories(parameters);
  }
}
