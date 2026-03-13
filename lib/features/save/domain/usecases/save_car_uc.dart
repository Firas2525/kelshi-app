import 'package:either_dart/either.dart';
import 'package:equatable/equatable.dart';
import 'package:super_app/features/cars/data/models/car_model/car_model.dart';

import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../repository/base_save_repo.dart';

class SaveCarUc extends BaseUseCase<List<CarModel>, SaveCarParameters> {
  final BaseSaveRepo baseSaveRepo;

  SaveCarUc(this.baseSaveRepo);

  @override
  Future<Either<Failure, List<CarModel>>> call(
      SaveCarParameters parameters) async {
    return await baseSaveRepo.saveCar(parameters);
  }
}

class SaveCarParameters extends Equatable {
  final int carID;

  const SaveCarParameters({required this.carID});

  @override
  List<Object?> get props => [carID];
}
