import 'package:either_dart/either.dart';
import 'package:equatable/equatable.dart';
import 'package:super_app/features/property/data/models/prop_detail_model/agent.dart';

import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../repository/base_prop_repo.dart';

class GetAgentListUc extends BaseUseCase<List<Agent>, GetAgentListParameters> {
  final BasePropRepo basePropRepo;

  GetAgentListUc(this.basePropRepo);

  @override
  Future<Either<Failure, List<Agent>>> call(
      GetAgentListParameters parameters) async {
    return await basePropRepo.getAgentList(parameters);
  }
}

class GetAgentListParameters extends Equatable {
  final int businessID;

  const GetAgentListParameters({required this.businessID});

  @override
  List<Object?> get props => [businessID];
}
