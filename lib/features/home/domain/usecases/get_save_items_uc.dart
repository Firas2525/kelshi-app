import 'package:either_dart/either.dart';

import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../../data/models/prop_model/prop_model.dart';
import '../../data/models/saved_model.dart';
import '../repository/base_home_repo.dart';

class GetHomeSaveItemsUc extends BaseUseCase<SavedModel, NoParameters> {
  final BaseHomeRepo baseHomeRepo;

  GetHomeSaveItemsUc(this.baseHomeRepo);

  @override
  Future<Either<Failure, SavedModel>> call(NoParameters parameters) async {
    return await baseHomeRepo.getSaveItems(parameters);
  }
}
