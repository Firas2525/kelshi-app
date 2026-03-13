import 'package:either_dart/either.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../repository/base_user_repo.dart';

class LoginUc extends BaseUseCase<void, LoginParameters> {
  final BaseUserRepo baseUserRepo;

  LoginUc(this.baseUserRepo);

  @override
  Future<Either<Failure, void>> call(LoginParameters parameters) async {
    return await baseUserRepo.login(parameters);
  }
}

class LoginParameters extends Equatable {
  final String email;
  final String password;
  final String fcmToken;

  const LoginParameters(
      {required this.email, required this.password, required this.fcmToken});

  @override
  List<Object?> get props => [email, password, fcmToken];
}
