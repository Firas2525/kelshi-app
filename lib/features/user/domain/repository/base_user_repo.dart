import 'package:either_dart/either.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/user/data/models/city_model.dart';
import 'package:super_app/features/user/domain/usecases/login_uc.dart';
import 'package:super_app/features/user/domain/usecases/register_uc.dart';
import 'package:super_app/features/user/domain/usecases/verify_otp_uc.dart';

import '../../../../core/network/error/failure.dart';
import '../usecases/forgot_pass_uc.dart';

abstract class BaseUserRepo {
  Future<Either<Failure, void>> login(LoginParameters parameters);
  Future<Either<Failure, void>> register(RegisterParameters parameters);
  Future<Either<Failure, void>> forgotPass(ForgotPassParameters parameters);
  Future<Either<Failure, void>> verifyOtp(VerifyOtpParameters parameters);
  Future<Either<Failure, List<CityModel>>> getCities(NoParameters parameters);
}
