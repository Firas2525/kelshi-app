import 'package:either_dart/either.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import '../../../user/data/models/city_model.dart';
import '../repository/base_trips_repo.dart';

class GetSyrianCitiesUc extends BaseUseCase<void, NoParameters> {
  final BaseTripsRepo baseProfileRepo;

  GetSyrianCitiesUc(this.baseProfileRepo);

  @override
  Future<Either<Failure, List<CityModel>>> call(NoParameters parameters) async {
    return await baseProfileRepo.getCities(parameters);
  }
}
