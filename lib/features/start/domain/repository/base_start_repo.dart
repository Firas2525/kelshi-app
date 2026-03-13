import 'package:either_dart/either.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/start/data/models/app_category_model.dart';
import 'package:super_app/features/start/data/models/base_category_model.dart';
import 'package:super_app/features/start/domain/usecases/get_business_by_id_uc.dart';
import '../../../../core/network/error/failure.dart';
import '../../data/models/start_model.dart';
import '../usecases/add_provider_uc.dart';

abstract class BaseStartRepo {
  Future<Either<Failure, StartModel>> getStart(
      NoParameters parameters);

  Future<Either<Failure, AppCategoryModel>> getBusinessById(
      GetBusinessByIdParameters parameters);

  Future<Either<Failure, void>> addProvider(
      AddProviderParameters parameters);

  Future<Either<Failure, List<BaseCategoryModel>>> getCategories(
      NoParameters parameters);
}
