import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/core/general_widgets/g_widget_app_bar.dart';
import 'package:super_app/features/trip/data/models/trip_model.dart';
import 'package:super_app/features/trip/domain/usecases/booking_trip_uc.dart';
import 'package:super_app/features/trip/domain/usecases/get_trips_search_uc.dart';
import 'package:super_app/features/trip/presentation/controller/trip_event.dart';
import 'package:super_app/features/trip/presentation/screens/trip_success_scr.dart';
import '../../../../../generated/l10n.dart';
import '../../../../app.dart';
import '../controller/trip_bloc.dart';
import '../controller/trip_state.dart';
import '../widgets/bus_widgets/listview_bus_traveler_inf.dart';

class BusTravelerInfScr extends StatefulWidget {
  const BusTravelerInfScr(
      {super.key,
      required this.tripId,
      required this.date,
      required this.numberOfTravelers,
      required this.trip,
      required this.reservedSeats,
      required this.parameters});

  final int tripId;
  final TripModel trip;
  final String date;
  final int numberOfTravelers;
  final List<dynamic> reservedSeats;
  final GetTripsParameters parameters;

  @override
  State<BusTravelerInfScr> createState() => _BusTravelerInfScrState();
}

class _BusTravelerInfScrState extends State<BusTravelerInfScr> {

  Future<bool> _onWillPop() async {
    context.read<TripsBloc>().add(GetTripsSearchRequested(widget.parameters));
    return true; // false يعني منع الرجوع
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop,
      child: GWidgetAppBar(
          onBack: () {
            _onWillPop();
            Navigator.of(context).pop();
          },
          title: S.of(context).travelerInformation,
          widget: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child:
                BlocConsumer<TripsBloc, TripsState>(listener: (context, state) {
              if (state is BookingTripSuccess) {
                Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) {
                    return TripSuccessScr();
                  },
                ));
              }
            }, builder: (context, state) {
              if (state is BusReadyToBook) {
                return ListViewBusTravelerInf(

                  number: widget.numberOfTravelers,
                  reservedSeats: widget.reservedSeats,
                  function: () {

                  }, trip: widget.trip, parameters: widget.parameters, tripId: widget.tripId, date: widget.date,
                );
              } else {
                return Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primary,
                  ),
                );
              }
            }),
          )),
    );
  }
}
