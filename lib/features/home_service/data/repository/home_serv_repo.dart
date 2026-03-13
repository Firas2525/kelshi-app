import 'package:either_dart/either.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/home_service/data/datasource/home_serv_remote_data_source.dart';
import 'package:super_app/core/general_models/home_service_model/g_model_service.dart';
import 'package:super_app/features/home_service/data/models/service_category_model.dart';
import 'package:super_app/features/home_service/domain/repository/base_home_serv_repo.dart';
import 'package:super_app/features/home_service/domain/usecases/add_home_service_review_uc.dart';
import 'package:super_app/features/home_service/domain/usecases/get_service_uc.dart';
import 'package:super_app/features/home_service/domain/usecases/get_services_uc.dart';

import '../../../../core/network/error/exception.dart';

class HomeServRepo extends BaseHomeServRepo {
  final BaseHomeServRemoteDataSource baseHomeServRemoteDataSource;

  HomeServRepo(this.baseHomeServRemoteDataSource);

  @override
  Future<Either<Failure, List<ServiceCategoryModel>>> getServicesCategories(
      NoParameters parameters) async {
    try {
      final result =
          await baseHomeServRemoteDataSource.getServicesCategories(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, List<GModelService>>> getSuggestedServices(
      NoParameters parameters) async {
    try {
      final result =
          await baseHomeServRemoteDataSource.getSuggestedServices(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, (List<GModelService>, bool)>> getServices(
      GetHomeServicesParameters parameters) async {
    try {
      final result = await baseHomeServRemoteDataSource.getServices(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GModelService>> addHomeServiceReview(
      AddHomeServiceReviewParameters parameters) async {
    try {
      final result = await baseHomeServRemoteDataSource.addReview(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GModelService>> getService(
      GetServiceParameters parameters) async {
    try {
      final result = await baseHomeServRemoteDataSource.getService(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }
}
