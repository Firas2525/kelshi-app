import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:super_app/features/trip/data/models/trip_model.dart';
import 'package:super_app/features/trip/domain/usecases/get_trips_search_uc.dart';
import '../../../../../app.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../core/general_widgets/g_widget_button.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';
import '../../../domain/usecases/booking_trip_uc.dart';
import '../../controller/trip_bloc.dart';
import '../../controller/trip_event.dart';
import '../../controller/trip_state.dart';
import '../../screens/bus_reserved_seats_scr.dart';
import '../../screens/bus_travelers_inf_scr.dart';
import '../car_widgets/car_traveler_inf_listview.dart';
import '../dashed_line_vertical.dart';
import '../stops_widget.dart';
import '../trip_widgets/trips_finction.dart';
import 'bus_travelers_inf_listview.dart';
import 'button_traveler_inf_widget.dart';

class ListViewBusTravelerInf extends StatefulWidget {
  const ListViewBusTravelerInf(
      {super.key,
      required this.number,
      required this.reservedSeats,
      required this.function,
      required this.trip,
      required this.parameters, required this.tripId, required this.date});
  final int number;
  final List<dynamic> reservedSeats;
  final Function function;
  final TripModel trip;
  final GetTripsParameters parameters;
  final int tripId;
  final String date;

  @override
  State<ListViewBusTravelerInf> createState() => _ListViewBusTravelerInfState();
}

class _ListViewBusTravelerInfState extends State<ListViewBusTravelerInf> {
  bool showStops = false;
  String type = "round_trip";
  late List<TextEditingController> nameControllers;
  TextEditingController phoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (phoneController.text == "") {
      nameControllers =
          List.generate(widget.number, (index) => TextEditingController());
    }
    final user = App.userModel.user;
    if (user != null) {
      phoneController.text = user.phone.toString();
      emailController.text = user.email.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    return ListView(
      children: [
        SizedBox(
          height: 20,
        ),
        StopsWidget(
          trip: widget.trip,
          parameters: widget.parameters,
        ),
        /*
        SizedBox(
          height: 20,
        ),
        ButtonTravelerInfWidget(
            function: () {
              Navigator.of(context).push(MaterialPageRoute(
                builder: (context) {
                  return BusTravelersInfScr(
                    number: widget.number,
                  );
                },
              ));
            },
            text: S.of(context).personalInformationTravelers,
            image: ImgAsset.peopleIcon),*/
        SizedBox(
          height: 10,
        ),
        BlocBuilder<TripsBloc, TripsState>(builder: (context, state) {
          if (state is BusReadyToBook) {
            return Column(
              children: [
                BusTravelersInfListView(
                  number: widget.number,
                  nameControllers: nameControllers,
                  phoneController: phoneController,
                  emailController: emailController,
                  state: state,
                ),
                SizedBox(
                  height: 10,
                ),
                GestureDetector(
                  child: Container(
                    decoration: BoxDecoration(
                        color: isLight ? Colors.white : Colors.white12,
                        borderRadius: BorderRadius.circular(10)),
                    child: Column(
                      children: [
                        SizedBox(
                          height: 10,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                SizedBox(
                                  width: 10,
                                ),
                                Container(
                                  height: 45,
                                  width: 45,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5),
                                      color:
                                          AppColors.redColor.withOpacity(0.2)),
                                  child: Center(
                                    child: Image(
                                      image: AssetImage(ImgAsset.bus3Icon),
                                      color: AppColors.redColor,
                                      height: 25,
                                      width: 25,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 10,
                                ),
                                Text(S.of(context).chooseTripType,
                                    style: GoogleFonts.roboto(
                                      color:isLight? Colors.black:Colors.white,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 12,
                                    )),
                              ],
                            ),
                            SizedBox(
                              height: 32,
                              width: 67,
                              child: Center(
                                  child: Icon(
                                Icons.arrow_forward_ios,
                                size: 14,
                              )),
                            )
                          ],
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(children: [
                              SizedBox(
                              width: 10,
                            ),
                              SizedBox(
                                height: 30,
                                width: 30,
                                child:Checkbox(
                                    checkColor: Color(0xff979797),
                                    activeColor: AppColors.primary.withOpacity(0.3),
                                    side: BorderSide(
                                        color: Color(0xff979797), width: 1.5),
                                    value: type=="one_way",
                                    onChanged: (onChanged) {
                                      if(onChanged??false){
                                        setState(() {
                                          type="one_way";
                                        });
                                      }else{
                                        setState(() {
                                          type="";
                                        });
                                      }
                                    }),
                              ),
                              Text(S.of(context).oneWay,
                                  style: GoogleFonts.roboto(
                                    color: Color(0xff979797),
                                    fontWeight: FontWeight.w500,
                                    fontSize: 13,
                                  )),
                              SizedBox(
                                width: 15,
                              ),
                              SizedBox(
                                height: 30,
                                width: 30,
                                child: Checkbox(
                                    checkColor: Color(0xff979797),
                                    activeColor: AppColors.primary.withOpacity(0.3),
                                    side: BorderSide(
                                        color: Color(0xff979797), width: 1.5),
                                    value: type=="round_trip",
                                    onChanged: (onChanged) {
                                      if(onChanged??false){
                                        setState(() {
                                          type="round_trip";
                                        });
                                      }else{
                                        setState(() {
                                          type="";
                                        });
                                      }
                                    }),
                              ),
                              Text(S.of(context).roundTrip,
                                  style: GoogleFonts.roboto(
                                    color: Color(0xff979797),
                                    fontWeight: FontWeight.w500,
                                    fontSize: 13,
                                  )),],),

                            Padding(padding: EdgeInsets.only(left: 20,right: 20),
                              child: Text(
                                  type=="one_way"?
                                  widget.trip.priceOneWay:widget.trip.price,
                                  style: GoogleFonts.roboto(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 13,
                                  )),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 15,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                ButtonTravelerInfWidget(
                    function: () {
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) {
                          return BusReservedSeats(
                              reservedSeats: widget.reservedSeats,
                              trip: widget.trip);
                        },
                      ));
                    },
                    text: S.of(context).reservedSeats,
                    image: ImgAsset.busIcon),
                SizedBox(
                  height: 20,
                ),
                GWidgetButton(
                  width: 400,
                  backgroundColor: AppColors.primary,
                  onPressed: () {
                    // Validation
                    for (int i = 0; i < nameControllers.length; i++) {
                      if (nameControllers[i].text.trim().isEmpty) {
                        App.snackBar(
                          body:
                              '${TripsFunction.getOrderLabel(i, context)}: ${S.of(context).fullName} ${S.of(context).CityRequired}',
                          isSucess: false,
                          context: context,
                        );
                        return;
                      } else if (phoneController.text == "" ||
                          emailController.text == "") {
                        App.snackBar(
                          body: "all fields are required",
                          isSucess: false,
                          context: context,
                        );
                        return;
                      }
                    }
                    List<String> names = [];
                    for (int i = 0; i < nameControllers.length; i++) {
                      names.add(nameControllers[i].text);
                    }
                    state.names = names;
                    state.phone = phoneController.text;
                    state.email = emailController.text;
                    if (state.seats.isEmpty ||
                        state.names.isEmpty ||
                        state.phone == ""||
                        state.email == ""
                    ) {
                      App.snackBar(
                          body: S.of(context).mustFillAllInformation, isSucess: false);
                    }
                    else if(
                    state.seats.length!=widget.parameters.numberOfTravers){
                      App.snackBar(
                          body: S.of(context).mustFillAllInformation, isSucess: false);
                    }
                    else {
                      context.read<TripsBloc>().add(BookingTripRequested(
                          BookingTripParameters(
                              tripId: widget.tripId,
                              seats: state.seats,
                              travelerNames: state.names,
                              phone: state.phone,
                              bookingDate: widget.date, email: state.email, tripType: type)));
                    }
                  },
                  text: S.of(context).BookNow,
                )
              ],
            );
          } else {
            return SizedBox();
          }
        }),
        SizedBox(
          height: 20,
        ),
      ],
    );
  }
}
