import 'package:either_dart/either.dart';
import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../../data/models/popular_search_model.dart';
import '../repository/base_search_repo.dart';

class GetPopularSearchUc
    extends BaseUseCase<List<PopularSearchModel>, NoParameters> {
  final BaseSearchRepo baseSearchRepo;

  GetPopularSearchUc(this.baseSearchRepo);

  @override
  Future<Either<Failure, List<PopularSearchModel>>> call(
      NoParameters parameters) async {
    return await baseSearchRepo.getPopular(parameters);
  }
}
