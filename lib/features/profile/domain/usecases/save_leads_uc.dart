import 'package:either_dart/either.dart';
import 'package:super_app/features/profile/domain/repository/base_profile_repo.dart';

import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';

class SaveLeadsUc extends BaseUseCase<void, SaveLeadsParameters> {
  final BaseProfileRepo baseProfileRepo;

  SaveLeadsUc(this.baseProfileRepo);

  @override
  Future<Either<Failure, void>> call(SaveLeadsParameters parameters) async {
    return await baseProfileRepo.saveLeads(parameters);
  }
}

class SaveLeadsParameters {
  final int propertyID;

  SaveLeadsParameters({required this.propertyID});
}
