import 'package:either_dart/either.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../../../salon/data/models/salon_model/salon_model.dart';
import '../repository/base_save_repo.dart';

class SaveSalonUc extends BaseUseCase<List<SalonModel>, SaveSalonParameters> {
  final BaseSaveRepo baseSaveRepo;

  SaveSalonUc(this.baseSaveRepo);

  @override
  Future<Either<Failure, List<SalonModel>>> call(
      SaveSalonParameters parameters) async {
    return await baseSaveRepo.saveSalon(parameters);
  }
}

class SaveSalonParameters extends Equatable {
  final int salonID;

  const SaveSalonParameters({required this.salonID});

  @override
  List<Object?> get props => [salonID];
}
