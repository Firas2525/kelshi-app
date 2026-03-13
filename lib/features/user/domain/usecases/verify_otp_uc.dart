import 'package:either_dart/either.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../repository/base_user_repo.dart';

class VerifyOtpUc extends BaseUseCase<void, VerifyOtpParameters> {
  final BaseUserRepo baseUserRepo;

  VerifyOtpUc(this.baseUserRepo);

  @override
  Future<Either<Failure, void>> call(VerifyOtpParameters parameters) async {
    return await baseUserRepo.verifyOtp(parameters);
  }
}

class VerifyOtpParameters extends Equatable {
  final String email;
  final String otp;

  const VerifyOtpParameters({required this.email, required this.otp});

  @override
  List<Object?> get props => [email, otp];
}
