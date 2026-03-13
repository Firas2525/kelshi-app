import 'package:either_dart/either.dart';
import '../../../../core/network/error/failure.dart';
import '../../data/models/prop_detail_model/agent.dart';
import '../../data/models/prop_detail_model/prop_detail_model.dart';
import '../usecases/get_agent_list_uc.dart';
import '../usecases/get_prop_detail_uc.dart';

abstract class BasePropRepo {
  Future<Either<Failure, PropDetailModel>> getPropDetail(
      GetPropDetailParameters parameters);
  Future<Either<Failure, List<Agent>>> getAgentList(
      GetAgentListParameters parameters);
}
