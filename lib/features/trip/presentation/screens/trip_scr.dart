import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/features/home/presentation/screens/home_scr.dart';
import 'package:super_app/features/trip/domain/usecases/get_cities.dart';
import 'package:super_app/features/trip/presentation/controller/trip_bloc.dart';
import 'package:super_app/features/trip/presentation/controller/trip_event.dart';
import 'package:super_app/features/trip/presentation/controller/trip_state.dart';
import 'package:super_app/features/user/domain/usecases/get_cities_uc.dart';
import '../../../../app.dart';
import '../widgets/trip_widgets/trip_search_listview.dart';

class TripScr extends StatefulWidget {
  const TripScr({super.key});

  @override
  State<TripScr> createState() => _TripScrState();
}

class _TripScrState extends State<TripScr> {
  @override
  void initState() {
    if (context.read<TripsBloc>().state is TripsInitial) {
      context.read<TripsBloc>().add(GetCitiesRequested());
    }

    final tripsState = context.read<TripsBloc>().state;

    if (tripsState is! CitiesLoaded) {
      context.read<TripsBloc>().add(GetCitiesRequested());
    }

    if (tripsState is CitiesLoaded) {
      final cities = tripsState.cities;
      if (cities.isEmpty) {
        context.read<TripsBloc>().add(GetCitiesRequested());
      }
    }

    // context.read<TripsBloc>().add(GetCitiesRequested());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<TripsBloc, TripsState>(listener: (context, state) {
        if (state is TripsInitial) {
          context.read<TripsBloc>().add(GetCitiesRequested());
        } else if (state is TripsFailure) {
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(
                builder: (_) => HomeScr(
                      index: 1,
                    )),
            (Route<dynamic> route) => route.isFirst,
          );
          context.read<TripsBloc>().add(GetCitiesRequested());
          App.snackBar(body: state.message, isSucess: false);
        }
      }, builder: (context, state) {
        if (state is CitiesLoaded) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: TripSearchListView(cities: state.cities),
          );
        } else if (state is TripsLoading) {
          return Center(
            child: CircularProgressIndicator(
              color: AppColors.primary,
            ),
          );
        } else if (state is TripsFailure) {
          return Center(
            child: Center(
              child: CircularProgressIndicator(
                color: AppColors.primary,
              ),
            ),
          );
        } else {
          return SizedBox();
        }
      }),
    );
  }
}
