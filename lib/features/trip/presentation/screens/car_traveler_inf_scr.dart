import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/core/general_widgets/g_widget_app_bar.dart';
import 'package:super_app/features/trip/data/models/trip_model.dart';
import 'package:super_app/features/trip/presentation/screens/trip_success_scr.dart';
import '../../../../../generated/l10n.dart';
import '../../../../app.dart';
import '../../domain/usecases/get_trips_search_uc.dart';
import '../controller/trip_bloc.dart';
import '../controller/trip_event.dart';
import '../controller/trip_state.dart';
import '../widgets/car_widgets/car_traveler_inf_listview.dart';

class CarTravelerInfScr extends StatefulWidget {
  const CarTravelerInfScr(
      {super.key,
      required this.tripId,
      required this.date,
      required this.parameters, required this.trip});

  final GetTripsParameters parameters;
  final int tripId;
  final String date;
  final TripModel trip;

  @override
  State<CarTravelerInfScr> createState() => _CarTravelerInfScrState();
}

class _CarTravelerInfScrState extends State<CarTravelerInfScr> {
  TextEditingController userPhone = TextEditingController();
  TextEditingController userName = TextEditingController();
  TextEditingController userEmail = TextEditingController();

  Future<bool> _onWillPop() async {
    context.read<TripsBloc>().add(GetTripsSearchRequested(widget.parameters));
    return true; // false يعني منع الرجوع
  }



  @override
  void initState() {
    super.initState();

    final user = App.userModel.user;
    if(user!=null){
      userPhone.text=user.phone.toString();
      userEmail.text=user.email.toString();}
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
          widget:
              BlocConsumer<TripsBloc, TripsState>(listener: (context, state) {
            if (state is BookingTripSuccess) {
              Navigator.of(context).push(MaterialPageRoute(
                builder: (context) {
                  return TripSuccessScr();
                },
              ));
            }
          }, builder: (context, state) {
            if (state is TripsLoading) {
              return Center(
                child: CircularProgressIndicator(
                  color: AppColors.primary,
                ),
              );
            } else {
              return CarTravelerInfListView(
                userName: userName,
                userPhone: userPhone,
                userEmail: userEmail,
                date: widget.date,
                parameters:widget.parameters,
                tripId: widget.tripId, trip: widget.trip,
              );
            }
          })),
    );
  }
}
