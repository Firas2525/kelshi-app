import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../app.dart';
import '../../../../../configs/app_locale.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../user/data/models/city_model.dart';
import '../../../../user/presentation/screens/login_scr.dart';
import '../../../domain/usecases/get_trips_search_uc.dart';
import '../../controller/trip_bloc.dart';
import '../../controller/trip_event.dart';
import '../../controller/trip_state.dart';
import '../../screens/bus_traveler_inf_scr.dart';
import '../trip_widgets/bottom_trips_header_widget.dart';
import '../trip_widgets/center_trips_header_widget.dart';
import '../trip_widgets/top_trips_header_widget.dart';
import '../trip_widgets/trip_inf_widget.dart';
import '../trip_widgets/trips_finction.dart';

class BusTripsColumn extends StatelessWidget {
  const BusTripsColumn(
      {super.key,
      required this.state,
      required this.numberController,
      required this.dateController,
      required this.cities,
      required this.citiesNames, required this.parameters});

  final TripsLoaded state;
  final TextEditingController numberController;
  final TextEditingController dateController;
  final List<CityModel> cities;
  final List<String> citiesNames;
  final GetTripsParameters parameters;
  @override
  Widget build(BuildContext context) {
    final localeController =
        LocaleControllerProvider.of(App.scaffoldMessengerKey.currentContext!);
    final langCode = localeController.locale.languageCode;
    return Column(
      children: [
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
                context.read<TripsBloc>().add(GetTripsSearchRequested(
                      GetTripsParameters(
                          date: state.parameters.date,
                          fromCityId: state.parameters.fromCityId,
                          numberOfTravers: state.parameters.numberOfTravers,
                          toCityId: state.parameters.toCityId,
                          vehicleType: "bus"),
                    ));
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
                        vehicleType: "bus")));
              },
              numberController: numberController,
              isBus: true,
            ),
            CenterTripsHeaderWidget(
              cities: cities,
              citiesNames: citiesNames,
              parameters: state.parameters,
              isBus: true,
            ),
            BottomTripsHeaderWidget(
              parameters: state.parameters,
              isBus: true,
            )
          ],
        ),
        Expanded(
            child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: ListView.builder(
                  itemCount: state.trips.length,
                  itemBuilder: (context, index) {
                    return TripInfWidget(
                      parameters: parameters,
                      function: () async {
                        if (App.userModel.token == null) {
                          await Navigator.pushNamed(context, LoginScr.route);
                          return;
                        }
                        context
                            .read<TripsBloc>()
                            .add(BusReadyToBookRequested([], []));

                        Navigator.of(context).push(MaterialPageRoute(
                          builder: (context) {
                            return BusTravelerInfScr(

                                tripId: state.trips[index].id,
                                date: state.parameters.date,
                                numberOfTravelers:
                                    state.parameters.numberOfTravers,
                                reservedSeats: state.trips[index].reservedSeats,
                                parameters: state.parameters, trip: state.trips[index],);
                          },
                        ));
                      },
                      image: ImgAsset.bus3Icon,
                      companyName: state.trips[index].company.name,
                      carType:
                          "${state.trips[index].route.vehicleType} ${state.trips[index].route.vehicleModel}",
                      isComplete: !state.trips[index].canBook,
                      startDate: TripsFunction.calculateArrivalTime(
                          state.trips[index].departureTime,
                          0,
                          langCode == "ar" ? "ar" : "en"),
                      endDate: TripsFunction.calculateArrivalTime(
                          state.trips[index].departureTime,
                          state.trips[index].route.duration,
                          langCode == "ar" ? "ar" : "en"),
                      availableSeats: state.trips[index].availableSeats,
                      price: state.trips[index].price,
                      isBus: true, companyId: state.trips[index].company.id, trip: state.trips[index],
                    );
                  },
                )))
      ],
    );
  }
}
