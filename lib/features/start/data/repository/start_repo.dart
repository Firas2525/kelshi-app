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
import 'package:super_app/features/start/data/models/app_category_model.dart';
import 'package:super_app/features/start/data/models/base_category_model.dart';
import 'package:super_app/features/start/data/models/start_model.dart';
import 'package:super_app/features/start/domain/usecases/get_business_by_id_uc.dart';

import '../../../../core/network/error/exception.dart';
import '../../domain/repository/base_start_repo.dart';
import '../../domain/usecases/add_provider_uc.dart';
import '../datasource/start_remote_data_source.dart';

class StartRepo extends BaseStartRepo {
  final BaseStartRemoteDataSource baseStartRemoteDataSource;

  StartRepo(this.baseStartRemoteDataSource);


  @override
  Future<Either<Failure, StartModel>> getStart(
      NoParameters parameters) async {
    try {
      final result = await baseStartRemoteDataSource.getStart(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, List<BaseCategoryModel>>> getCategories(
      NoParameters parameters)async {
    try {
      final result = await baseStartRemoteDataSource.getBaseCategories(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, AppCategoryModel>> getBusinessById(
      GetBusinessByIdParameters parameters) async {
    try {
      final result = await baseStartRemoteDataSource.getBusinessById(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, void>> addProvider(
      AddProviderParameters parameters) async {
    try {
      final result = await baseStartRemoteDataSource.addProvider(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }
}
