import 'package:either_dart/either.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/home/data/models/prop_model/sub_category.dart';
import '../../../../core/network/error/failure.dart';
import '../../data/models/filters_model/filters_model.dart';
import '../usecases/get_max_distance.dart';
import '../usecases/get_sub_categories_uc.dart';

abstract class BaseFiltersRepo {
  Future<Either<Failure, FiltersModel>> getFilters(NoParameters parameters);
  Future<Either<Failure, List<SubCategory>>> getSubCategories(
      GetSubCategoriesParameters parameters);
  Future<Either<Failure, int>> getMaxDistance(
      GetMaxDistanceParameters parameters);
}
