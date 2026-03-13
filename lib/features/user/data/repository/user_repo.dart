import 'package:either_dart/either.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/user/data/models/city_model.dart';
import 'package:super_app/features/user/domain/repository/base_user_repo.dart';
import 'package:super_app/features/user/domain/usecases/forgot_pass_uc.dart';
import 'package:super_app/features/user/domain/usecases/login_uc.dart';
import 'package:super_app/features/user/domain/usecases/register_uc.dart';
import 'package:super_app/features/user/domain/usecases/verify_otp_uc.dart';

import '../../../../core/network/error/exception.dart';
import '../datasource/user_remote_data_source.dart';

class UserRepo extends BaseUserRepo {
  final BaseUserRemoteDataSource baseUserRemoteDataSource;

  UserRepo(this.baseUserRemoteDataSource);

  @override
  Future<Either<Failure, List<CityModel>>> getCities(
      NoParameters parameters) async {
    try {
      final result = await baseUserRemoteDataSource.getCities(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, void>> login(LoginParameters parameters) async {
    try {
      final result = await baseUserRemoteDataSource.login(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, void>> register(RegisterParameters parameters) async {
    try {
      final result = await baseUserRemoteDataSource.register(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, void>> forgotPass(
      ForgotPassParameters parameters) async {
    try {
      final result = await baseUserRemoteDataSource.forgotPass(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, void>> verifyOtp(
      VerifyOtpParameters parameters) async {
    try {
      final result = await baseUserRemoteDataSource.verifyOtp(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }
}
