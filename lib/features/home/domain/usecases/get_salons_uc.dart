import 'package:either_dart/either.dart';
import 'package:equatable/equatable.dart';
import 'package:super_app/features/salon/data/models/salon_model/salon_model.dart';

import '../../../../core/network/error/failure.dart';
import '../../../../core/params/params_model.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../repository/base_home_repo.dart';

class GetSalonsUc extends BaseUseCase<List<SalonModel>, GetSalonsParameters> {
  final BaseHomeRepo baseHomeRepo;

  GetSalonsUc(this.baseHomeRepo);

  @override
  Future<Either<Failure, List<SalonModel>>> call(
      GetSalonsParameters parameters) async {
    return await baseHomeRepo.getSalons(parameters);
  }
}

class GetSalonsParameters extends Equatable {
  final ParamsModel paramsModel;

  const GetSalonsParameters({
    required this.paramsModel,
  });

  @override
  List<Object?> get props => [
        paramsModel,
      ];
}
