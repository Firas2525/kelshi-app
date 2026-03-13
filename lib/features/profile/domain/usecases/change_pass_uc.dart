import 'package:either_dart/either.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/profile/domain/repository/base_profile_repo.dart';

class ChangePassUc extends BaseUseCase<void, ChangePassParameters> {
  final BaseProfileRepo baseProfileRepo;
  ChangePassUc(this.baseProfileRepo);

  @override
  Future<Either<Failure, void>> call(ChangePassParameters parameters) async {
    return await baseProfileRepo.changePass(parameters);
  }
}

class ChangePassParameters {
  final String newPassword;
  final String newPasswordConfirmation;

  ChangePassParameters(
      {required this.newPassword, required this.newPasswordConfirmation});

  Map<String, String> toFileds() => {
        'new_password': newPassword,
        'new_password_confirmation': newPasswordConfirmation
      };
}
