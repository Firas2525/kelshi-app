import 'package:either_dart/either.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/features/property/data/models/prop_detail_model/agent.dart';
import 'package:super_app/features/property/data/models/prop_detail_model/prop_detail_model.dart';
import 'package:super_app/features/property/data/datasource/prop_remote_data_source.dart';
import 'package:super_app/features/property/domain/repository/base_prop_repo.dart';
import 'package:super_app/features/property/domain/usecases/get_agent_list_uc.dart';
import 'package:super_app/features/property/domain/usecases/get_prop_detail_uc.dart';
import '../../../../core/network/error/exception.dart';

class PropRepo extends BasePropRepo {
  final BasePropRemoteDataSource basePropRemoteDataSource;

  PropRepo(this.basePropRemoteDataSource);

  @override
  Future<Either<Failure, PropDetailModel>> getPropDetail(
      GetPropDetailParameters parameters) async {
    try {
      final result = await basePropRemoteDataSource.getPropDetail(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, List<Agent>>> getAgentList(
      GetAgentListParameters parameters) async {
    try {
      final result = await basePropRemoteDataSource.getAgentList(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }
}
