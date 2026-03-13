import 'package:either_dart/either.dart';
import 'package:equatable/equatable.dart';
import 'package:super_app/core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../../data/models/prop_detail_model/prop_detail_model.dart';
import '../repository/base_prop_repo.dart';

class GetPropDetailUc
    extends BaseUseCase<PropDetailModel, GetPropDetailParameters> {
  final BasePropRepo basePropRepo;

  GetPropDetailUc(this.basePropRepo);

  @override
  Future<Either<Failure, PropDetailModel>> call(
      GetPropDetailParameters parameters) async {
    return await basePropRepo.getPropDetail(parameters);
  }
}

class GetPropDetailParameters extends Equatable {
  final int propID;

  const GetPropDetailParameters({required this.propID});

  @override
  List<Object?> get props => [propID];
}
