import 'package:either_dart/either.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/user/data/models/city_model.dart';
import 'package:super_app/features/user/domain/repository/base_user_repo.dart';

import '../../../../core/network/error/failure.dart';

class GetCitiesUc extends BaseUseCase<List<CityModel>, NoParameters> {
  final BaseUserRepo baseUserRepo;

  GetCitiesUc(this.baseUserRepo);

  @override
  Future<Either<Failure, List<CityModel>>> call(NoParameters parameters) async {
    return await baseUserRepo.getCities(parameters);
  }
}
