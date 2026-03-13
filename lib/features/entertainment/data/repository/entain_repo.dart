import 'package:either_dart/either.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/entertainment/data/datasource/entain_remote_data_source.dart';
import 'package:super_app/features/entertainment/domain/repository/base_entain_repo.dart';
import 'package:super_app/features/home_service/data/models/service_category_model.dart';

import '../../../../core/network/error/exception.dart';

class EntainRepo extends BaseEntainRepo {
  final BaseEntainRemoteDataSource baseEntainRemoteDataSource;

  EntainRepo(this.baseEntainRemoteDataSource);

  @override
  Future<Either<Failure, List<ServiceCategoryModel>>> getEntainCategories(
      NoParameters parameters) async {
    try {
      final result =
          await baseEntainRemoteDataSource.getEntainCategories(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }
}
