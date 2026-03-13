import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:super_app/features/trip/presentation/widgets/trip_widgets/trips_finction.dart';
import '../../../../../configs/app_colors.dart';
import '../../../domain/usecases/get_trips_search_uc.dart';
import '../../controller/trip_bloc.dart';
import '../../controller/trip_event.dart';

class BottomTripsHeaderWidget extends StatefulWidget {
  const BottomTripsHeaderWidget(
      {super.key, required this.parameters, required this.isBus});

  final bool isBus;
  final GetTripsParameters parameters;

  @override
  State<BottomTripsHeaderWidget> createState() =>
      _BottomTripsHeaderWidgetState();
}

class _BottomTripsHeaderWidgetState extends State<BottomTripsHeaderWidget> {
  int selectedIndex = 0;
  List days = [];

  @override
  void initState() {
    days = getMonthDays();
    for (int i = 0; i < days.length; i++) {
      if (days[i].toString().contains(widget.parameters.date)) {
        setState(() {
          selectedIndex = i;
        });
      }
    }
    super.initState();
  }

  List<DateTime> getMonthDays() {
    final now = DateTime.now();
    return List.generate(30, (i) => DateTime(now.year, now.month, now.day + i));
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 0,
      child: SizedBox(
        width: MediaQuery.of(context).size.width,
        height: 30,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: getMonthDays().length,
          itemBuilder: (context, index) {
            final date = getMonthDays()[index];
            final label = "${TripsFunction.monthShort(date.month)} ${date.day}";
            return Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: InkWell(
                onTap: () {
                  setState(() {
                    selectedIndex = index;
                  });
                  widget.parameters.date =
                      getMonthDays()[selectedIndex].toString();
                  context.read<TripsBloc>().add(GetTripsSearchRequested(
                      GetTripsParameters(
                          date: widget.parameters.date.substring(0, 10),
                          fromCityId: widget.parameters.fromCityId,
                          numberOfTravers: widget.parameters.numberOfTravers,
                          toCityId: widget.parameters.toCityId,
                          vehicleType: widget.isBus ? "bus" : "private car")));
                },
                child: Container(
                  decoration: BoxDecoration(
                      border: Border(
                          bottom: BorderSide(
                              color: selectedIndex == index
                                  ? AppColors.primary
                                  : Colors.black,
                              width: 2))),
                  padding: EdgeInsets.only(bottom: 2),
                  child: Text(label,
                      style: GoogleFonts.roboto(
                        color: Colors.white,
                        fontWeight: FontWeight.w400,
                        fontSize: 12,
                      )),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
