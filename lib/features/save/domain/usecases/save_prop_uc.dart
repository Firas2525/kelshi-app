import 'package:either_dart/either.dart';
import 'package:equatable/equatable.dart';
import 'package:super_app/core/network/error/failure.dart';

import '../../../../core/usecase/base_use_case.dart';
import '../../../home/data/models/prop_model/prop_model.dart';
import '../repository/base_save_repo.dart';

class SavePropUc extends BaseUseCase<List<PropModel>, SavePropParameters> {
  final BaseSaveRepo baseSaveRepo;

  SavePropUc(this.baseSaveRepo);

  @override
  Future<Either<Failure, List<PropModel>>> call(
      SavePropParameters parameters) async {
    return await baseSaveRepo.saveProp(parameters);
  }
}

class SavePropParameters extends Equatable {
  final int propID;

  const SavePropParameters({required this.propID});

  @override
  List<Object?> get props => [propID];
}
