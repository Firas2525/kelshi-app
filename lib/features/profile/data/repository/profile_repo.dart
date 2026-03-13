import 'package:either_dart/either.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/profile/data/datasource/profile_Remote_data_source.dart';
import 'package:super_app/features/profile/data/models/currency_model.dart';
import 'package:super_app/features/profile/data/models/profile_model/profile_model.dart';
import 'package:super_app/features/profile/domain/repository/base_profile_repo.dart';
import 'package:super_app/features/profile/domain/usecases/change_pass_uc.dart';
import 'package:super_app/features/profile/domain/usecases/save_leads_uc.dart';
import 'package:super_app/features/profile/domain/usecases/send_help_uc.dart';
import 'package:super_app/features/profile/domain/usecases/update_user_uc.dart';

import '../../../../core/network/error/exception.dart';

class ProfileRepo extends BaseProfileRepo {
  final BaseProfileRemoteDataSource baseProfileRemoteDataSource;

  ProfileRepo(this.baseProfileRemoteDataSource);
  @override
  Future<Either<Failure, ProfileModel>> getCurrentUser(
      NoParameters parameters) async {
    try {
      final result =
          await baseProfileRemoteDataSource.getCurrentUser(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, ProfileModel>> updateUser(
      UpdateUserParameters parameters) async {
    try {
      final result = await baseProfileRemoteDataSource.updateUser(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, void>> changePass(
      ChangePassParameters parameters) async {
    try {
      final result = await baseProfileRemoteDataSource.changePass(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, void>> sendHelp(SendHelpParameters parameters) async {
    try {
      final result = await baseProfileRemoteDataSource.sendHelp(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, void>> saveLeads(
      SaveLeadsParameters parameters) async {
    try {
      final result = await baseProfileRemoteDataSource.saveLeads(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, List<CurrencyModel>>> getCurList(
      NoParameters parameters) async {
    try {
      final result = await baseProfileRemoteDataSource.getCurList(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }
}
