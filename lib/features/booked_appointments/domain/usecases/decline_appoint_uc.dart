import 'package:either_dart/either.dart';

import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../repository/base_appoint_repo.dart';

class DeclineAppointUc extends BaseUseCase<void, DeclineAppointParameters> {
  final BaseAppointRepo baseAppointRepo;

  DeclineAppointUc(this.baseAppointRepo);

  @override
  Future<Either<Failure, void>> call(
      DeclineAppointParameters parameters) async {
    return await baseAppointRepo.declineAppoint(parameters);
  }
}

class DeclineAppointParameters {
  final int appointID;

  DeclineAppointParameters({required this.appointID});
}
