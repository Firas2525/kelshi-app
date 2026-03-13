import 'package:either_dart/either.dart';
import 'package:super_app/features/booked_appointments/domain/repository/base_appoint_repo.dart';
import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../../data/models/appoint_model/appoint_model.dart';

class GetAppointListUc extends BaseUseCase<List<AppointModel>, NoParameters> {
  final BaseAppointRepo baseAppointRepo;

  GetAppointListUc(this.baseAppointRepo);

  @override
  Future<Either<Failure, List<AppointModel>>> call(
      NoParameters parameters) async {
    return await baseAppointRepo.getAppointList(parameters);
  }
}
