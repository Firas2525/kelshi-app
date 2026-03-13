import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:super_app/features/trip/data/models/trip_model.dart';
import 'package:super_app/features/trip/domain/usecases/get_trips_search_uc.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../core/general_widgets/g_widget_button.dart';
import '../../../../../core/general_widgets/g_widget_txt_field.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';
import '../../../domain/usecases/booking_trip_uc.dart';
import '../../controller/trip_bloc.dart';
import '../../controller/trip_event.dart';
import '../dashed_line_vertical.dart';
import '../stops_widget.dart';
import '../trip_widgets/trip_widget_txt_field.dart';

class CarTravelerInfListView extends StatefulWidget {
  const CarTravelerInfListView(
      {super.key,
      required this.userName,
      required this.userPhone,
      required this.userEmail,
      required this.date,
      required this.tripId,
      required this.trip, required this.parameters});

  final TextEditingController userName;
  final TextEditingController userPhone;
  final TextEditingController userEmail;
  final String date;
  final int tripId;
  final TripModel trip;
  final GetTripsParameters parameters;

  @override
  State<CarTravelerInfListView> createState() => _CarTravelerInfListViewState();
}

class _CarTravelerInfListViewState extends State<CarTravelerInfListView> {
  bool showStops = false;

  String type = "round_trip";

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    return ListView(
      children: [
        SizedBox(
          height: 20,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: StopsWidget(trip: widget.trip, parameters: widget.parameters,),
        ),
        SizedBox(
          height: 10,
        ),
        Divider(
          color: AppColors.textColor.withOpacity(0.5),
        ),
        SizedBox(
          height: 10,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Text(S.of(context).phoneNumber,
              style: GoogleFonts.roboto(
                color: isLight ? Colors.black : Colors.white,
                fontWeight: FontWeight.w500,
                fontSize: 12,
              )),
        ),
        SizedBox(
          height: 10,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: TripWidgetTxtField(
            hintTxt: S.of(context).phoneNumber,
            imgPath: ImgAsset.callIcon,
            controller: widget.userPhone,
          ),
        ),
        SizedBox(
          height: 10,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Text(S.of(context).Email,
              style: GoogleFonts.roboto(
                color: isLight ? Colors.black : Colors.white,
                fontWeight: FontWeight.w500,
                fontSize: 12,
              )),
        ),
        SizedBox(
          height: 10,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: TripWidgetTxtField(
            hintTxt: S.of(context).Email,
            imgPath: ImgAsset.callIcon,
            controller: widget.userEmail,
          ),
        ),
        SizedBox(
          height: 10,
        ),
        Divider(
          color: AppColors.textColor.withOpacity(0.5),
        ),
        SizedBox(
          height: 10,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Text(S.of(context).fullName,
              style: GoogleFonts.roboto(
                color: isLight ? Colors.black : Colors.white,
                fontWeight: FontWeight.w500,
                fontSize: 12,
              )),
        ),
        SizedBox(
          height: 10,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: GWidgetTxtField(
            hintTxt: S.of(context).fullName,
            controller: widget.userName,
          ),
        ),
        SizedBox(
          height: 20,
        ),

        SizedBox(
          height: 10,
        ),
        Padding(padding: EdgeInsets.symmetric(horizontal: 20),
          child: GestureDetector(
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
                      Row(children: [ SizedBox(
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

                      Padding(padding: EdgeInsets.only(left: 20),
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
        ),
        SizedBox(
          height: 20,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: GWidgetButton(
            backgroundColor: AppColors.primary,
            onPressed: () {
              context.read<TripsBloc>().add(BookingTripRequested(
                  BookingTripParameters(
                      bookingDate: widget.date.substring(0, 10),
                      phone: widget.userPhone.text,
                      seats: [],
                      travelerNames: [widget.userName.text],
                      tripId: widget.tripId, email: widget.userEmail.text, tripType: type)));
            },
            text: S.of(context).BookNow,
          ),
        )
      ],
    );
  }
}


