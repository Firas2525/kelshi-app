import 'package:either_dart/either.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/features/salon/data/datasource/salon_remote_data_source.dart';
import 'package:super_app/features/salon/domain/repository/base_salon_repo.dart';
import 'package:super_app/features/salon/domain/usecases/add_review_uc.dart';
import 'package:super_app/features/salon/domain/usecases/book_salon_uc.dart';
import 'package:super_app/features/salon/domain/usecases/get_services_salon_uc.dart';

import '../../../../core/general_models/home_service_model/g_model_service.dart';
import '../../../../core/network/error/exception.dart';

class SalonRepo extends BaseSalonRepo {
  final BaseSalonRemoteDataSource baseSalonRemoteDataSource;

  SalonRepo(this.baseSalonRemoteDataSource);

  @override
  Future<Either<Failure, List<GModelService>>> getServicesSalon(
      GetServicesSalonParameters parameters) async {
    try {
      final result = await baseSalonRemoteDataSource.getServices(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, void>> bookSalon(BookParameters parameters) async {
    try {
      final result = await baseSalonRemoteDataSource.bookSalon(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, List<GModelService>>> addReview(
      AddReviewParameters parameters) async {
    try {
      final result = await baseSalonRemoteDataSource.addReview(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }
}
