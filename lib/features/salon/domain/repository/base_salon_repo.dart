import 'package:either_dart/either.dart';
import 'package:super_app/features/salon/domain/usecases/get_services_salon_uc.dart';

import '../../../../core/general_models/home_service_model/g_model_service.dart';
import '../../../../core/network/error/failure.dart';
import '../usecases/add_review_uc.dart';
import '../usecases/book_salon_uc.dart';

abstract class BaseSalonRepo {
  Future<Either<Failure, List<GModelService>>> getServicesSalon(
      GetServicesSalonParameters parameters);
  Future<Either<Failure, void>> bookSalon(BookParameters parameters);
  Future<Either<Failure, List<GModelService>>> addReview(
      AddReviewParameters parameters);
}
