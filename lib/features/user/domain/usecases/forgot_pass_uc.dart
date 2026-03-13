import 'package:either_dart/either.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../repository/base_user_repo.dart';

class ForgotPassUc extends BaseUseCase<void, ForgotPassParameters> {
  final BaseUserRepo baseUserRepo;

  ForgotPassUc(this.baseUserRepo);

  @override
  Future<Either<Failure, void>> call(ForgotPassParameters parameters) async {
    return await baseUserRepo.forgotPass(parameters);
  }
}

class ForgotPassParameters extends Equatable {
  final String email;

  const ForgotPassParameters({required this.email});

  @override
  List<Object?> get props => [email];
}
