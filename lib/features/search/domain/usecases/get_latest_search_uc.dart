import 'package:either_dart/either.dart';
import 'package:super_app/features/search/data/models/latest_search_model.dart';

import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../repository/base_search_repo.dart';

class GetLatestSearchUc
    extends BaseUseCase<List<LatestSearchModel>, NoParameters> {
  final BaseSearchRepo baseSearchRepo;

  GetLatestSearchUc(this.baseSearchRepo);

  @override
  Future<Either<Failure, List<LatestSearchModel>>> call(
      NoParameters parameters) async {
    return await baseSearchRepo.getLatest(parameters);
  }
}
