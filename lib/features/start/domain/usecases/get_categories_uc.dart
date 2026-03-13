import 'package:either_dart/either.dart';
import 'package:super_app/features/start/data/models/base_category_model.dart';
import 'package:super_app/features/start/data/models/base_category_model.dart';
import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../../data/models/start_model.dart';
import '../repository/base_start_repo.dart';

class GetBaseCategoriesUc extends BaseUseCase<List<BaseCategoryModel>, NoParameters> {
  final BaseStartRepo baseStartRepo;

  GetBaseCategoriesUc(this.baseStartRepo);

  @override
  Future<Either<Failure, List<BaseCategoryModel>>> call(NoParameters parameters) async {
    return await baseStartRepo.getCategories(parameters);
  }
}
