import 'package:either_dart/either.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/booked_appointments/data/datasource/appoint_remote_data_source.dart';
import 'package:super_app/features/booked_appointments/data/models/appoint_model/appoint_model.dart';
import 'package:super_app/features/booked_appointments/domain/repository/base_appoint_repo.dart';
import 'package:super_app/features/booked_appointments/domain/usecases/decline_appoint_uc.dart';

import '../../../../core/network/error/exception.dart';

class AppointRepo extends BaseAppointRepo {
  final BaseAppointRemoteDataSource baseAppointRemoteDataSource;

  AppointRepo(this.baseAppointRemoteDataSource);
  @override
  Future<Either<Failure, List<AppointModel>>> getAppointList(
      NoParameters parameters) async {
    try {
      final result =
          await baseAppointRemoteDataSource.getAppointList(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, void>> declineAppoint(
      DeclineAppointParameters parameters) async {
    try {
      final result =
          await baseAppointRemoteDataSource.declineAppoint(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }
}
