import 'package:either_dart/either.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import '../../data/models/trip_model.dart';
import '../repository/base_trips_repo.dart';

class GetTripsSearchUc
    extends BaseUseCase<List<TripModel>, GetTripsParameters> {
  final BaseTripsRepo baseProfileRepo;
  GetTripsSearchUc(this.baseProfileRepo);

  @override
  Future<Either<Failure, List<TripModel>>> call(
      GetTripsParameters parameters) async {
    return await baseProfileRepo.getTripsSearch(parameters);
  }
}

class GetTripsParameters {
  int fromCityId;
  int toCityId;
  String date;
  final String vehicleType;
  int numberOfTravers;

  GetTripsParameters(
      {required this.date,
      required this.fromCityId,
      required this.numberOfTravers,
      required this.toCityId,
      required this.vehicleType});

  Map<String, dynamic> toFileds() => {
        'date': date,
        'from_city_id': fromCityId,
        'number_of_travers': numberOfTravers,
        'to_city_id': toCityId,
        'vehicle_type': vehicleType,
      };
}
