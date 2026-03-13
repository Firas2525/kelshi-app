import 'package:either_dart/either.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import '../../data/models/booking_model.dart';
import '../../data/models/trip_model.dart';
import '../repository/base_trips_repo.dart';

class GetUserTripsUc extends BaseUseCase<List<BookingModel>, NoParameters> {
  final BaseTripsRepo baseProfileRepo;
  GetUserTripsUc(this.baseProfileRepo);

  @override
  Future<Either<Failure, List<BookingModel>>> call(
      NoParameters parameters) async {
    return await baseProfileRepo.getUserTrips(parameters);
  }
}
