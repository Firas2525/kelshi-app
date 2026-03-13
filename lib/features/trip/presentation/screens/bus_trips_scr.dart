import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/features/trip/domain/usecases/get_trips_search_uc.dart';
import 'package:super_app/features/trip/presentation/controller/trip_event.dart';
import 'package:super_app/features/user/data/models/city_model.dart';
import '../controller/trip_bloc.dart';
import '../controller/trip_state.dart';
import '../widgets/bus_widgets/bus_trips_column.dart';

class BusTripsScr extends StatefulWidget {
  BusTripsScr(
      {super.key,
      required this.parameters,
      required this.cities,
      required this.citiesNames});

  GetTripsParameters parameters;
  final List<CityModel> cities;
  final List<String> citiesNames;

  @override
  State<BusTripsScr> createState() => _BusTripsScrState();
}

class _BusTripsScrState extends State<BusTripsScr> {
  @override
  void initState() {
    context.read<TripsBloc>().add(GetTripsSearchRequested(GetTripsParameters(
        date: widget.parameters.date,
        fromCityId: widget.parameters.fromCityId,
        numberOfTravers: widget.parameters.numberOfTravers,
        toCityId: widget.parameters.toCityId,
        vehicleType: "bus")));

    super.initState();
  }

  Future<bool> _onWillPop() async {
    context.read<TripsBloc>().add(GetCitiesRequested());
    return true; // false يعني منع الرجوع
  }

  @override
  Widget build(BuildContext context) {
    TextEditingController dateController = TextEditingController();
    TextEditingController numberController = TextEditingController();
    dateController.text = widget.parameters.date.toString();
    return WillPopScope(
        onWillPop: _onWillPop,
        child: Scaffold(
          body: BlocBuilder<TripsBloc, TripsState>(builder: (context, state) {
            if (state is TripsLoaded) {
              return BusTripsColumn(
                  state: state,
                  numberController: numberController,
                  dateController: dateController,
                  cities: widget.cities,
                  citiesNames: widget.citiesNames, parameters: widget.parameters,);
            } else {
              return Center(
                child: CircularProgressIndicator(
                  color: AppColors.primary,
                ),
              );
            }
          }),
        ));
  }
}
