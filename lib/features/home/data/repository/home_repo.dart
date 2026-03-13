import 'package:either_dart/either.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/home/data/models/category_model.dart';
import 'package:super_app/features/home/data/models/prop_model/prop_model.dart';
import 'package:super_app/features/home/data/models/saved_model.dart';
import 'package:super_app/features/home/domain/repository/base_home_repo.dart';
import 'package:super_app/features/home/domain/usecases/get_prop_list_uc.dart';
import 'package:super_app/features/home/domain/usecases/get_salons_uc.dart';
import 'package:super_app/features/home/domain/usecases/save_item_uc.dart';
import 'package:super_app/features/salon/data/models/salon_model/salon_model.dart';

import '../../../../core/network/error/exception.dart';
import '../datasource/home_remote_data_source.dart';

class HomeRepo extends BaseHomeRepo {
  final BaseHomeRemoteDataSource baseHomeRemoteDataSource;

  HomeRepo(this.baseHomeRemoteDataSource);

  @override
  Future<Either<Failure, (List<PropModel>, bool)>> getProp(
      GetPropParamters parameters) async {
    try {
      final result = await baseHomeRemoteDataSource.getProp(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, SavedModel>> saveItem(
      SaveItemParameters parameters) async {
    try {
      final result = await baseHomeRemoteDataSource.saveItem(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, SavedModel>> getSaveItems(
      NoParameters parameters) async {
    try {
      final result = await baseHomeRemoteDataSource.getSaveItems(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, Map<String, List<CategoryModel>>>> getCategories(
      NoParameters parameters) async {
    try {
      final result = await baseHomeRemoteDataSource.getCategories(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, List<SalonModel>>> getSalons(
      GetSalonsParameters parameters) async {
    try {
      final result = await baseHomeRemoteDataSource.getSalons(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }
}
