import 'package:either_dart/either.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/home_service/data/models/service_category_model.dart';

import '../../../../core/network/error/failure.dart';
import '../../../../core/general_models/home_service_model/g_model_service.dart';
import '../usecases/add_home_service_review_uc.dart';
import '../usecases/get_service_uc.dart';
import '../usecases/get_services_uc.dart';

abstract class BaseHomeServRepo {
  Future<Either<Failure, List<ServiceCategoryModel>>> getServicesCategories(
      NoParameters parameters);
  Future<Either<Failure, List<GModelService>>> getSuggestedServices(
      NoParameters parameters);
  Future<Either<Failure, (List<GModelService>, bool)>> getServices(
      GetHomeServicesParameters parameters);
  Future<Either<Failure, GModelService>> addHomeServiceReview(
      AddHomeServiceReviewParameters parameters);
  Future<Either<Failure, GModelService>> getService(
      GetServiceParameters parameters);
}
