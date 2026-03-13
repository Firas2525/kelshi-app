import 'package:either_dart/either.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/filters/data/datasource/filters_remote_data_source.dart';
import 'package:super_app/features/filters/data/models/filters_model/filters_model.dart';
import 'package:super_app/features/filters/domain/repository/base_filters_repo.dart';
import 'package:super_app/features/filters/domain/usecases/get_max_distance.dart';
import 'package:super_app/features/filters/domain/usecases/get_sub_categories_uc.dart';
import 'package:super_app/features/home/data/models/prop_model/sub_category.dart';

import '../../../../core/network/error/exception.dart';

class FiltersRepo extends BaseFiltersRepo {
  final BaseFiltersRemoteDataSource baseFiltersRemoteDataSource;

  FiltersRepo(this.baseFiltersRemoteDataSource);

  @override
  Future<Either<Failure, FiltersModel>> getFilters(
      NoParameters parameters) async {
    try {
      final result = await baseFiltersRemoteDataSource.getFilters(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, List<SubCategory>>> getSubCategories(
      GetSubCategoriesParameters parameters) async {
    try {
      final result =
      await baseFiltersRemoteDataSource.getSubCategories(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, int>> getMaxDistance(
      GetMaxDistanceParameters parameters) async {
    try {
      final result =
      await baseFiltersRemoteDataSource.getMaxDistance(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }
}
