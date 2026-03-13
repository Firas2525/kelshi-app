import 'package:either_dart/either.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/cars/data/datasource/cars_remote_data_source.dart';
import 'package:super_app/features/cars/data/models/car_make_model.dart';
import 'package:super_app/features/cars/data/models/car_model/car_model.dart';
import 'package:super_app/features/cars/domain/repository/base_cars_repo.dart';
import 'package:super_app/features/cars/domain/usecases/get_cars_models_uc.dart';
import 'package:super_app/features/cars/domain/usecases/get_cars_uc.dart';
import 'package:super_app/features/cars/domain/usecases/inquiry_car_uc.dart';

import '../../../../core/network/error/exception.dart';
import '../models/car_model/car_color_model.dart';

class CarsRepo extends BaseCarsRepo {
  final BaseCarsRemoteDataSource baseCarsRemoteDataSource;

  CarsRepo(this.baseCarsRemoteDataSource);

  @override
  Future<Either<Failure, (List<CarMakeModel>, List<CarColorModel>)>> getCarsMakes(
      NoParameters parameters) async {
    try {
      final result = await baseCarsRemoteDataSource.getCarsMakes(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, List<CarModel>>> getCars(
      GetCarsParameters parameters) async {
    try {
      final result = await baseCarsRemoteDataSource.getCars(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, List<CarMakeModel>>> getCarsModels(
      GetCarsModelsParameters parameters) async {
    try {
      final result = await baseCarsRemoteDataSource.getCarsModels(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, void>> inquiryCar(
      InquiryCarParameters parameters) async {
    try {
      final result = await baseCarsRemoteDataSource.inquiryCar(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }
}
