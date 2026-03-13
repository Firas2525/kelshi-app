import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/configs/app_font_style.dart';
import 'package:super_app/features/user/presentation/screens/login_scr.dart';
import '../../../../../app.dart';
import '../../../../../configs/app_locale.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';
import '../../../../user/data/models/city_model.dart';
import '../../../domain/usecases/get_trips_search_uc.dart';
import '../../controller/trip_bloc.dart';
import '../../controller/trip_event.dart';
import '../../controller/trip_state.dart';
import '../../screens/car_traveler_inf_scr.dart';
import '../trip_widgets/bottom_trips_header_widget.dart';
import '../trip_widgets/center_trips_header_widget.dart';
import '../trip_widgets/top_trips_header_widget.dart';
import '../trip_widgets/trip_inf_widget.dart';
import '../trip_widgets/trips_finction.dart';

class CarTripsColumn extends StatelessWidget {
  const CarTripsColumn(
      {super.key,
      required this.state,
      required this.numberController,
      required this.dateController,
      required this.cities,
      required this.citiesNames});

  final TripsLoaded state;
  final TextEditingController numberController;
  final TextEditingController dateController;
  final List<CityModel> cities;
  final List<String> citiesNames;

  @override
  Widget build(BuildContext context) {
    final localeController =
        LocaleControllerProvider.of(App.scaffoldMessengerKey.currentContext!);
    final langCode = localeController.locale.languageCode;
    return Column(children: [
      Stack(
        children: [
          Container(
            width: double.infinity,
            height: 180,
            decoration: BoxDecoration(
              color: Colors.black,
            ),
          ),
          TopTripsHeaderWidget(
            controller: dateController,
            functionDate: () {
              state.parameters.date = dateController.text;
              context.read<TripsBloc>().add(
                    GetTripsSearchRequested(GetTripsParameters(
                      date: state.parameters.date,
                      fromCityId: state.parameters.fromCityId,
                      numberOfTravers: state.parameters.numberOfTravers,
                      toCityId: state.parameters.toCityId,
                      vehicleType: "private car",
                    )),
                  );
            },
            functionNumber: () {
              state.parameters.numberOfTravers =
                  int.parse(numberController.text);
              context.read<TripsBloc>().add(GetTripsSearchRequested(
                  GetTripsParameters(
                      date: state.parameters.date,
                      fromCityId: state.parameters.fromCityId,
                      numberOfTravers: state.parameters.numberOfTravers,
                      toCityId: state.parameters.toCityId,
                      vehicleType: "private car")));
            },
            numberController: numberController,
            isBus: false,
          ),
          CenterTripsHeaderWidget(
            parameters: state.parameters,
            cities: cities,
            citiesNames: citiesNames,
            isBus: false,
          ),
          BottomTripsHeaderWidget(
            parameters: state.parameters,
            isBus: false,
          )
        ],
      ),
      state.trips.isEmpty
          ? Expanded(
              child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.hourglass_empty_outlined),
                SizedBox(height: 10),
                Text(S.of(context).no_trips_yet,
                    style: AppFontStyle(fontSize: 16).getFontStyle())
              ],
            ))
          : Expanded(
              child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: ListView.builder(
                itemCount: state.trips.length,
                itemBuilder: (context, index) {
                  return TripInfWidget(trip:
                      state.trips[index],
                      function: () async {
                        if (App.userModel.token == null) {
                          await Navigator.pushNamed(context, LoginScr.route);
                          return;
                        }
                        Navigator.of(context).push(MaterialPageRoute(
                          builder: (context) {
                            return CarTravelerInfScr(
                                tripId: state.trips[index].id,
                                date: state.parameters.date,
                                parameters: state.parameters, trip: state.trips[index],);
                          },
                        ));
                      },
                      image: ImgAsset.bus3Icon,
                      startDate: TripsFunction.calculateArrivalTime(
                          state.trips[index].departureTime,
                          0,
                          langCode == "ar" ? "ar" : "en"),
                      endDate: TripsFunction.calculateArrivalTime(
                          state.trips[index].departureTime,
                          state.trips[index].route.duration,
                          langCode == "ar" ? "ar" : "en"),
                      availableSeats: 0,
                      price: state.trips[index].price,
                      isBus: false,
                      companyName: state.trips[index].company.name,
                      carType:
                          "${state.trips[index].route.vehicleType} ${state.trips[index].route.vehicleModel}",
                      isComplete: !state.trips[index].canBook,  companyId: state.trips[index].company.id,
                    parameters: state.parameters);
                },
              ),
            ))
    ]);
  }
}
