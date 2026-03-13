import 'package:either_dart/either.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import '../repository/base_trips_repo.dart';

class BookingTripUc extends BaseUseCase<void, BookingTripParameters> {
  final BaseTripsRepo baseProfileRepo;
  BookingTripUc(this.baseProfileRepo);

  @override
  Future<Either<Failure, void>> call(BookingTripParameters parameters) async {
    return await baseProfileRepo.bookingTrip(parameters);
  }
}

class BookingTripParameters {
  final int tripId;
  final List<int> seats;
  final String bookingDate;
  final List<String> travelerNames;
  final String phone;
  final String email;
  final String tripType;

  BookingTripParameters(
      {required this.tripId,
      required this.seats,
      required this.bookingDate,
      required this.email,
      required this.phone,
      required this.tripType,
      required this.travelerNames});

  Map<String, String> toFileds() {
    Map<String, String> _map = {
      'booking_date': bookingDate,
      'trip_id': "$tripId",
      'trip_type': "$tripType",
      'phone': phone,
      'email': email,
    };
    for (int i = 0; i < travelerNames.length; i++) {
      _map.addAll({"traveler_names[$i]": "${travelerNames[i]}"});
    }
    for (int i = 0; i < seats.length; i++) {
      _map.addAll({"seats[$i]": "${seats[i]}"});
    }

    if (seats.length == 0) {
      _map.addAll({"seats[0]": "${1}"});
    }
    return _map;
  }
}
