import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:super_app/core/general_widgets/g_widget_app_bar.dart';
import 'package:super_app/features/trip/data/models/booking_model.dart';
import 'package:super_app/features/trip/presentation/widgets/saved_trips_widgets/wrap_seats_widget.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';
import '../../../../configs/app_colors.dart';
import '../controller/trip_bloc.dart';
import '../controller/trip_event.dart';
import '../widgets/trip_widgets/trip_widget_txt_field.dart';

class SavedBookingDetailsScr extends StatefulWidget {
  const SavedBookingDetailsScr({super.key, required this.trip});

  final BookingModel trip;

  @override
  State<SavedBookingDetailsScr> createState() => _SavedBookingDetailsScrState();
}

class _SavedBookingDetailsScrState extends State<SavedBookingDetailsScr> {
  List<TextEditingController> names = [];
  TextEditingController phoneController = TextEditingController();

  @override
  void initState() {
    context.read<TripsBloc>().add(GetBookedTrips());
    for (int i = 0; i < widget.trip.travelerNames.length; i++) {
      names.add(TextEditingController());
      names[i].text = widget.trip.travelerNames[i];
    }
    phoneController.text = widget.trip.numberOfSeats.toString();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    // حساب ارتفاع GridView ديناميكياً (عدد الصفوف = المقاعد / 3)
    int seatCount = widget.trip.seats.length;
    int gridColumns = 3;
    double seatItemHeight = 80; // عدل حسب تصميمك
    double gridHeight = seatCount > 0
        ? (((seatCount / gridColumns).ceil()) * seatItemHeight + 16)
        : 0;

    return GWidgetAppBar(
      title: S.of(context).bookingDetails,
      widget: ListView(
        padding: EdgeInsets.zero,
        children: [
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Text(S.of(context).phoneNumber,
                style: GoogleFonts.roboto(
                  color: isLight ? Colors.black : Colors.white,
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
                )),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: TripWidgetTxtField(
              controller: phoneController,
              enabled: false,
              hintTxt: S.of(context).phoneNumber,
              imgPath: ImgAsset.callIcon,
            ),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Text(S.of(context).travelerInformation,
                style: GoogleFonts.roboto(
                  color: isLight ? Colors.black : Colors.white,
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
                )),
          ),
          SizedBox(height: 10),
          for (int i = 0; i < names.length; i++)
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20.0, vertical: 5),
              child: TripWidgetTxtField(
                enabled: false,
                controller: names[i],
                hintTxt: S.of(context).travelers + " $i",
                imgPath: ImgAsset.peopleIcon,
              ),
            ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Text(S.of(context).reservedSeatNumbers,
                style: GoogleFonts.roboto(
                  color: isLight ? Colors.black : Colors.white,
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
                )),
          ),
          SizedBox(height: 10),
          seatCount > 0
              ? SizedBox(
                  height: gridHeight,
                  child: WrapSeatsWidget(seats: widget.trip.seats),
                )
              : Container(),
          SizedBox(height: 10),
        ],
      ),
    );
  }
}
