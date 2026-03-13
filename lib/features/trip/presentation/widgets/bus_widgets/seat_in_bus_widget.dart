import 'package:flutter/material.dart';
import 'package:super_app/features/trip/presentation/widgets/bus_widgets/seat_widget.dart';

import '../../controller/trip_state.dart';

class SeatInBusWidget extends StatefulWidget {
  const SeatInBusWidget(
      {super.key,
      required this.index,
      required this.reservedSeats,
      required this.start,
      required this.state});

  final int index;
  final BusReadyToBook state;
  final List<dynamic> reservedSeats;
  final int start;

  @override
  State<SeatInBusWidget> createState() => _SeatInBusWidgetState();
}

class _SeatInBusWidgetState extends State<SeatInBusWidget> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (widget.reservedSeats.contains("${widget.start + widget.index}")) {
        } else {
          setState(() {
            if (widget.state.seats.contains(widget.start + widget.index)) {
              widget.state.seats.remove(widget.start + widget.index);
            } else {
              widget.state.seats.add(widget.start + widget.index);
            }
          });
        }
      },
      child: SeatWidget(
        index: widget.start + widget.index,
        selected: widget.state.seats.contains(widget.start + widget.index),
        booked: widget.reservedSeats.contains("${widget.start + widget.index}"),
      ),
    );
  }
}
