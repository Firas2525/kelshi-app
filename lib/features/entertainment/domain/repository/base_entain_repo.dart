import 'package:either_dart/either.dart';
import 'package:super_app/features/home_service/data/models/service_category_model.dart';

import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';

abstract class BaseEntainRepo {
  Future<Either<Failure, List<ServiceCategoryModel>>> getEntainCategories(
      NoParameters parameters);
}
