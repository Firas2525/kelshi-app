import 'package:either_dart/either.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/profile/data/models/profile_model/profile_model.dart';
import 'package:super_app/features/profile/domain/repository/base_profile_repo.dart';

class GetCurrentUserUc extends BaseUseCase<ProfileModel, NoParameters> {
  final BaseProfileRepo baseProfileRepo;
  GetCurrentUserUc(this.baseProfileRepo);

  @override
  Future<Either<Failure, ProfileModel>> call(NoParameters parameters) async {
    return await baseProfileRepo.getCurrentUser(parameters);
  }
}
