import 'package:flutter/material.dart';
import 'package:super_app/core/general_widgets/g_widget_app_bar.dart';
import 'package:super_app/features/trip/data/models/trip_model.dart';
import '../../../../../generated/l10n.dart';
import '../widgets/bus_widgets/seats_details.dart';
import '../widgets/bus_widgets/colors_details_colors.dart';

class BusReservedSeats extends StatefulWidget {
  const BusReservedSeats({super.key, required this.reservedSeats, required this.trip});
  final List<dynamic> reservedSeats;
  final TripModel trip;
  @override
  State<BusReservedSeats> createState() => _BusReservedSeatsState();
}

class _BusReservedSeatsState extends State<BusReservedSeats> {
  @override
  Widget build(BuildContext context) {
    return GWidgetAppBar(
      title: S.of(context).reservedSeats,
      widget: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 20,
          ),
          ColorsDetailsColors(),
          SizedBox(
            height: 10,
          ),
          SeatsDetails(reservedSeats: widget.reservedSeats,trip:widget.trip)
        ],
      ),
    );
  }
}
