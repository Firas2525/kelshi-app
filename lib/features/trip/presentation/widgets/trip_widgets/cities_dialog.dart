import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../configs/app_colors.dart';
import '../../../../user/data/models/city_model.dart';
import '../../../domain/usecases/get_trips_search_uc.dart';
import '../../controller/trip_bloc.dart';
import '../../controller/trip_event.dart';
import '../../controller/trip_state.dart';

class CitiesDialog extends StatelessWidget {
  CitiesDialog(
      {super.key,
      required this.tempValue,
      required this.selected,
      required this.governorates,
      required this.cities,
      required this.state,
      required this.parameters,
      required this.from});

  String tempValue;
  String selected;
  final List<String> governorates;
  final List<CityModel> cities;
  final TripsLoaded state;
  final GetTripsParameters parameters;
  final bool from;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.black,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        width: 320,
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('اختر المحافظة',
                style: GoogleFonts.roboto(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
                textAlign: TextAlign.center),
            const SizedBox(height: 20),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: tempValue,
                  isExpanded: true,
                  dropdownColor: Colors.white,
                  style: GoogleFonts.roboto(
                      color: AppColors.primary, fontSize: 16),
                  items: governorates
                      .map((e) => DropdownMenuItem(
                            value: e,
                            child: Text(e,
                                style: GoogleFonts.roboto(
                                    color: AppColors.primary)),
                          ))
                      .toList(),
                  onChanged: (v) {
                    tempValue = v!;
                    from
                        ? state.parameters.fromCityId =
                            cities.where((e) => e.name == v).first.id ?? 0
                        : state.parameters.toCityId =
                            cities.where((e) => e.name == v).first.id ?? 0;

                    selected = cities
                            .where((e) =>
                                e.id ==
                                (from
                                    ? parameters.fromCityId
                                    : parameters.toCityId))
                            .first
                            .name ??
                        "";

                    context
                        .read<TripsBloc>()
                        .add(GetTripsSearchRequested(state.parameters));
                    Navigator.of(context).pop(v);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
