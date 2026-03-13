import 'package:either_dart/either.dart';
import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../../data/models/start_model.dart';
import '../repository/base_start_repo.dart';

class GetStartUc extends BaseUseCase<StartModel, NoParameters> {
  final BaseStartRepo baseStartRepo;

  GetStartUc(this.baseStartRepo);

  @override
  Future<Either<Failure, StartModel>> call(NoParameters parameters) async {
    return await baseStartRepo.getStart(parameters);
  }
}
