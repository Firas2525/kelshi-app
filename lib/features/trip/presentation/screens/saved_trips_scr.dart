import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/features/trip/presentation/controller/trip_event.dart';
import 'package:super_app/features/trip/presentation/screens/saved_booking_details_scr.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../app.dart';
import '../../../../configs/app_font_style.dart';
import '../../../../configs/app_locale.dart';
import '../../../../generated/l10n.dart';
import '../../../save/presentation/widgets/save_widget_empty.dart';
import '../../domain/usecases/get_trips_search_uc.dart';
import '../controller/trip_bloc.dart';
import '../controller/trip_state.dart';
import '../widgets/trip_widgets/trip_inf_widget.dart';
import '../widgets/trip_widgets/trips_finction.dart';

class SavedTripsScr extends StatefulWidget {
  const SavedTripsScr({
    super.key,
    required this.indexSelected,
  });

  final int indexSelected;

  @override
  State<SavedTripsScr> createState() => _SavedTripsScrState();
}

class _SavedTripsScrState extends State<SavedTripsScr> {
  // Future<bool> _onWillPop() async {
  //   //context.read<TripsBloc>().add(GetCitiesRequested());
  //   return true; // false يعني منع الرجوع
  // }

  @override
  Widget build(BuildContext context) {
    final localeController =
        LocaleControllerProvider.of(App.scaffoldMessengerKey.currentContext!);
    final langCode = localeController.locale.languageCode;
    return Padding(
      padding: EdgeInsets.only(left: 20, right: 20, top: 5),
      child: BlocConsumer<TripsBloc, TripsState>(listener: (context, state) {
        if (state is TripsInitial) {
          context.read<TripsBloc>().add(GetBookedTrips());
        }
      }, builder: (context, state) {
        if (state is BookingTripsLoaded) {
          // List trips=state.trips.where((e)=>e.status)
          if (state.trips.isEmpty) {
            return Center(
              child: Text(S.of(context).no_appointments,
                  style: AppFontStyle().getFontStyle()),
            );
          }
          return ListView.builder(
              padding: EdgeInsets.only(bottom: 10, top: 20),
              itemCount: state.trips.length,
              itemBuilder: (context, index) {
                return TripInfWidget(
                  parameters: GetTripsParameters(
                      date: state.trips[index].date,
                      fromCityId: state.trips[index].trip.route.fromCity.id,
                      numberOfTravers:
                          state.trips[index].trip.route.fromCity.id,
                      toCityId: state.trips[index].trip.route.toCity.id,
                      vehicleType:"private car"),
                  function: () {
                    Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) {
                        return SavedBookingDetailsScr(trip: state.trips[index]);
                      },
                    ));
                  },
                  image: ImgAsset.bus3Icon,
                  companyName: state.trips[index].trip.company.name,
                  carType:
                      "${state.trips[index].trip.route.vehicleType} ${state.trips[index].trip.route.vehicleModel}",
                  isComplete: state.trips[index].status == "pending",
                  startDate: TripsFunction.calculateArrivalTime(
                      state.trips[index].trip.departureTime,
                      0,
                      langCode == "ar" ? "ar" : "en"),
                  endDate: TripsFunction.calculateArrivalTime(
                      state.trips[index].trip.departureTime,
                      state.trips[index].trip.route.duration,
                      langCode == "ar" ? "ar" : "en"),
                  availableSeats: state.trips[index].trip.availableSeats,
                  price: state.trips[index].trip.price,
                  isBus: true,
                  saved: true,
                  companyId: state.trips[index].trip.company.id, trip: state.trips[index].trip,
                );
              });
        } else if (state is TripsLoading) {
          return Center(
            child: CircularProgressIndicator(
              color: AppColors.primary,
            ),
          );
        } else {
          return SaveWidgetEmpty();
        }
      }),
    );
  }
}
