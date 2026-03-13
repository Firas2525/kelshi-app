import 'package:either_dart/either.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../../../../core/general_models/home_service_model/g_model_service.dart';
import '../repository/base_save_repo.dart';

class SaveHsUc extends BaseUseCase<List<GModelService>, SaveHsParameters> {
  final BaseSaveRepo baseSaveRepo;

  SaveHsUc(this.baseSaveRepo);

  @override
  Future<Either<Failure, List<GModelService>>> call(
      SaveHsParameters parameters) async {
    return await baseSaveRepo.saveHs(parameters);
  }
}

class SaveHsParameters extends Equatable {
  final int homeServiceID;

  const SaveHsParameters({required this.homeServiceID});

  @override
  List<Object?> get props => [homeServiceID];
}
