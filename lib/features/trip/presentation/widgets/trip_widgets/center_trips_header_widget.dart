import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:super_app/features/trip/domain/usecases/get_trips_search_uc.dart';

import '../../../../../configs/app_colors.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';
import '../../../../user/data/models/city_model.dart';
import '../../controller/trip_bloc.dart';
import '../../controller/trip_event.dart';
import '../../controller/trip_state.dart';
import 'cities_dialog.dart';
import 'img_column.dart';

class CenterTripsHeaderWidget extends StatefulWidget {
  const CenterTripsHeaderWidget(
      {super.key,
      required this.cities,
      required this.citiesNames,
      required this.parameters,
      required this.isBus});

  final List<CityModel> cities;
  final List<String> citiesNames;
  final GetTripsParameters parameters;
  final bool isBus;

  @override
  State<CenterTripsHeaderWidget> createState() =>
      _CenterTripsHeaderWidgetState();
}

class _CenterTripsHeaderWidgetState extends State<CenterTripsHeaderWidget> {
  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    final List<String> governorates = widget.citiesNames;
    String selectedFrom = widget.cities
            .where((e) => e.id == widget.parameters.fromCityId)
            .first
            .name ??
        "";
    String selectedTo = widget.cities
            .where((e) => e.id == widget.parameters.toCityId)
            .first
            .name ??
        "";
    return BlocBuilder<TripsBloc, TripsState>(builder: (context, state) {
      if (state is TripsLoaded) {
        return Positioned(
          top: 50,
          child: SizedBox(
            width: MediaQuery.of(context).size.width,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(S.of(context).from,
                        style: GoogleFonts.roboto(
                          color: Colors.white,
                          fontWeight: FontWeight.w400,
                          fontSize: 12,
                        )),
                    GestureDetector(
                      onTap: () async {
                        final value = await showDialog<String>(
                          context: context,
                          builder: (context) {
                            String tempValue = selectedFrom;
                            return CitiesDialog(
                              tempValue: tempValue,
                              selected: tempValue,
                              governorates: governorates,
                              cities: widget.cities,
                              state: state,
                              parameters: widget.parameters,
                              from: true,
                            );
                          },
                        );
                        if (value != null) {
                          setState(() {
                            selectedFrom = value;
                          });
                        }
                      },
                      child: Text(selectedFrom,
                          style: GoogleFonts.roboto(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                          )),
                    ),
                  ],
                ),
                ImgColumn(isBus: widget.isBus),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(S.of(context).to,
                        style: GoogleFonts.roboto(
                          color: Colors.white,
                          fontWeight: FontWeight.w400,
                          fontSize: 12,
                        )),
                    GestureDetector(
                      onTap: () async {
                        final value = await showDialog<String>(
                          context: context,
                          builder: (context) {
                            String value1 = selectedTo;
                            return CitiesDialog(
                                tempValue: value1,
                                selected: value1,
                                governorates: governorates,
                                cities: widget.cities,
                                state: state,
                                parameters: widget.parameters,
                                from: false);
                          },
                        );
                        if (value != null) {
                          setState(() {
                            selectedTo = value;
                          });
                        }
                      },
                      child: Text(selectedTo,
                          style: GoogleFonts.roboto(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                          )),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      } else {
        return SizedBox();
      }
    });
  }
}
