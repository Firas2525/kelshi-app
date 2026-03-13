import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../configs/app_colors.dart';
import '../../../user/data/models/city_model.dart';
import '../../domain/usecases/get_trips_search_uc.dart';
import '../controller/trip_bloc.dart';
import '../controller/trip_event.dart';
import '../controller/trip_state.dart';
import '../widgets/car_widgets/car_trips_column.dart';

class CarTripsScr extends StatefulWidget {
  CarTripsScr(
      {super.key,
      required this.parameters,
      required this.cities,
      required this.citiesNames});

  GetTripsParameters parameters;
  final List<CityModel> cities;
  final List<String> citiesNames;

  @override
  State<CarTripsScr> createState() => _CarTripsScrState();
}

class _CarTripsScrState extends State<CarTripsScr> {
  Future<bool> _onWillPop() async {
    context.read<TripsBloc>().add(GetCitiesRequested());
    return true; // false يعني منع الرجوع
  }

  @override
  void initState() {
    context.read<TripsBloc>().add(GetTripsSearchRequested(GetTripsParameters(
        date: widget.parameters.date,
        fromCityId: widget.parameters.fromCityId,
        numberOfTravers: widget.parameters.numberOfTravers,
        toCityId: widget.parameters.toCityId,
        vehicleType: "private car")));

    super.initState();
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
          return CarTripsColumn(
            state: state,
            cities: widget.cities,
            citiesNames: widget.citiesNames,
            dateController: dateController,
            numberController: numberController,
          );
        } else {
          return Center(
            child: CircularProgressIndicator(
              color: AppColors.primary,
            ),
          );
        }
      })),
    );
  }
}
