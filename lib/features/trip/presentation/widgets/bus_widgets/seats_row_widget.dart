import 'package:flutter/material.dart';
import 'package:super_app/features/trip/presentation/widgets/bus_widgets/seat_in_bus_widget.dart';
import '../../controller/trip_state.dart';

class SeatsRowWidget extends StatelessWidget {
  const SeatsRowWidget({
    super.key,
    required this.state,
    required this.reservedSeats,
    required this.start,
    required this.allSeats,
  });

  final BusReadyToBook state;
  final List<dynamic> reservedSeats;
  final int start;  final int allSeats;

  @override
  Widget build(BuildContext context) {
    List<int> seatNumbers = [];

    for (int i = 1; i <= 4; i++) {
      int seatIndex = start + i;
      if (seatIndex <= allSeats) {
        seatNumbers.add(seatIndex);
      }
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: seatNumbers.take(2).map((number) {
            return Padding(
              padding: const EdgeInsets.only(right: 10),
              child: SeatInBusWidget(
                index: number - start,
                state: state,
                reservedSeats: reservedSeats,
                start: start,
              ),
            );
          }).toList(),
        ),
        Row(
          children: seatNumbers.skip(2).map((number) {
            return Padding(
              padding: const EdgeInsets.only(right: 10),
              child: SeatInBusWidget(
                index: number - start,
                state: state,
                reservedSeats: reservedSeats,
                start: start,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
