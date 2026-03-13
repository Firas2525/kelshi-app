import 'package:either_dart/either.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/booked_appointments/data/models/appoint_model/appoint_model.dart';

import '../../../../core/network/error/failure.dart';
import '../usecases/decline_appoint_uc.dart';

abstract class BaseAppointRepo {
  Future<Either<Failure, List<AppointModel>>> getAppointList(
      NoParameters parameters);
  Future<Either<Failure, void>> declineAppoint(
      DeclineAppointParameters parameters);
}
