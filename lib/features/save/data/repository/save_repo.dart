import 'package:either_dart/either.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/cars/data/models/car_model/car_model.dart';
import 'package:super_app/features/home/data/models/prop_model/prop_model.dart';
import 'package:super_app/core/general_models/home_service_model/g_model_service.dart';
import 'package:super_app/features/salon/data/models/salon_model/salon_model.dart';
import 'package:super_app/features/save/data/datasource/save_remote_data_source.dart';
import 'package:super_app/features/save/domain/repository/base_save_repo.dart';
import 'package:super_app/features/save/domain/usecases/save_car_uc.dart';
import 'package:super_app/features/save/domain/usecases/save_hs_uc.dart';
import 'package:super_app/features/save/domain/usecases/save_prop_uc.dart';
import 'package:super_app/features/save/domain/usecases/save_salon_uc.dart';

import '../../../../core/network/error/exception.dart';

class SaveRepo extends BaseSaveRepo {
  final BaseSaveRemoteDataSource baseSaveRemoteDataSource;

  SaveRepo(this.baseSaveRemoteDataSource);

  @override
  Future<Either<Failure, List<PropModel>>> saveProp(
      SavePropParameters parameters) async {
    try {
      final result = await baseSaveRemoteDataSource.saveProp(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, (List<PropModel>, List<SalonModel>)>> getSaveProp(
      NoParameters parameters) async {
    try {
      final result = await baseSaveRemoteDataSource.getSaveProp(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, List<CarModel>>> getSaveCar(
      NoParameters parameters) async {
    try {
      final result = await baseSaveRemoteDataSource.getSaveCar(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, List<CarModel>>> saveCar(
      SaveCarParameters parameters) async {
    try {
      final result = await baseSaveRemoteDataSource.saveCar(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, List<SalonModel>>> saveSalon(
      SaveSalonParameters parameters) async {
    try {
      final result = await baseSaveRemoteDataSource.saveSalon(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, List<GModelService>>> getSaveHs(
      NoParameters parameters) async {
    try {
      final result = await baseSaveRemoteDataSource.getSaveHs(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, List<GModelService>>> saveHs(
      SaveHsParameters parameters) async {
    try {
      final result = await baseSaveRemoteDataSource.saveHs(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }
}
