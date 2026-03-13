import 'package:either_dart/either.dart';

import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../repository/base_profile_repo.dart';

class SendHelpUc extends BaseUseCase<void, SendHelpParameters> {
  final BaseProfileRepo baseProfileRepo;
  SendHelpUc(this.baseProfileRepo);

  @override
  Future<Either<Failure, void>> call(SendHelpParameters parameters) async {
    return await baseProfileRepo.sendHelp(parameters);
  }
}

class SendHelpParameters {
  final String name;
  final String email;
  final String message;

  Map<String, String> toFileds() => {
        'name': name,
        'email': email,
        'message': message,
      };

  SendHelpParameters(
      {required this.name, required this.email, required this.message});
}
