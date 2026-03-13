import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:super_app/features/trip/domain/usecases/get_trips_search_uc.dart';
import 'package:super_app/features/trip/presentation/widgets/trip_widgets/trip_widget_drop_down.dart';
import 'package:super_app/features/trip/presentation/widgets/trip_widgets/trip_widget_txt_field.dart';
import 'package:super_app/features/user/data/models/city_model.dart';
import '../../../../../app.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../core/general_widgets/g_widget_button.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';
import '../../screens/car_trips_scr.dart';
import '../../screens/bus_trips_scr.dart';
import '_trip_date_picker_field.dart';
import 'car_or_bus_widget.dart';

class TripSearchListView extends StatefulWidget {
  const TripSearchListView({super.key, required this.cities});

  final List<CityModel> cities;

  @override
  State<TripSearchListView> createState() => _TripSearchListViewState();
}

class _TripSearchListViewState extends State<TripSearchListView> {
  List<String> syrianCities = [];
  String fromCity = "";
  String toCity = "";
  String date = DateTime.now().toString();
  TextEditingController dateController = TextEditingController();
  TextEditingController travellersNumberController = TextEditingController();
  bool isBus = true;
  @override
  void initState() {
    for (int i = 0; i < widget.cities.length; i++) {
      syrianCities.add(widget.cities[i].name.toString());
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    return ListView(
      children: [
        SizedBox(
          height: 20,
        ),
        CarOrBusWidget(
          isBus: isBus,
          function1: () {
            setState(() {
              isBus = false;
            });
          },
          function2: () {
            setState(() {
              isBus = true;
            });
          },
        ),
        SizedBox(
          height: 15,
        ),
        Text(S.of(context).from,
            style: GoogleFonts.roboto(
              color: isLight ? Colors.black : Colors.white,
              fontWeight: FontWeight.w400,
              fontSize: 12,
            )),
        SizedBox(
          height: 5,
        ),
        TripWidgetDropDown(
          items: syrianCities,
          onChanged: (value) {
            setState(() {
              fromCity = value!;
            });
          },
          hint: S.of(context).selectStartingGovernorate,
          imgPath: ImgAsset.send2Icon,
        ),
        SizedBox(
          height: 15,
        ),
        Text(S.of(context).to,
            style: GoogleFonts.roboto(
              color: isLight ? Colors.black : Colors.white,
              fontWeight: FontWeight.w400,
              fontSize: 12,
            )),
        SizedBox(
          height: 5,
        ),
        TripWidgetDropDown(
          items: syrianCities,
          onChanged: (value) {
            setState(() {
              toCity = value!;
            });
          },
          hint: S.of(context).selectDestinationGovernorate,
          imgPath: ImgAsset.send2Icon,
        ),
        SizedBox(
          height: 15,
        ),
        Text(S.of(context).tripDate,
            style: GoogleFonts.roboto(
              color: isLight ? Colors.black : Colors.white,
              fontWeight: FontWeight.w400,
              fontSize: 12,
            )),
        SizedBox(
          height: 5,
        ),
        TripDatePickerField(
          controller: dateController,
        ),
        SizedBox(
          height: 15,
        ),
        Text(S.of(context).travelers,
            style: GoogleFonts.roboto(
              color: isLight ? Colors.black : Colors.white,
              fontWeight: FontWeight.w400,
              fontSize: 12,
            )),
        SizedBox(
          height: 5,
        ),
        TripWidgetTxtField(
          hintTxt: S.of(context).selectNumberOfTravelers,
          imgPath: ImgAsset.peopleIcon,
          textInputType: TextInputType.number,
          controller: travellersNumberController,
        ),
        SizedBox(
          height: 40,
        ),
        GWidgetButton(
          text: S.of(context).Search,
          backgroundColor: AppColors.primary,
          onPressed: () {
            // Validation logic
            if (fromCity.isEmpty) {
              App.snackBar(
                  body: S.of(context).selectStartingGovernorate,
                  isSucess: false,
                  context: context);
              return;
            }
            if (toCity.isEmpty) {
              App.snackBar(
                  body: S.of(context).selectDestinationGovernorate,
                  isSucess: false,
                  context: context);
              return;
            }
            if (dateController.text.isEmpty) {
              App.snackBar(
                  body: S.of(context).tripDate,
                  isSucess: false,
                  context: context);
              return;
            }
            if (travellersNumberController.text.isEmpty) {
              App.snackBar(
                  body: S.of(context).selectNumberOfTravelers,
                  isSucess: false,
                  context: context);
              return;
            }
            int? fromC =
                widget.cities.where(((e) => e.name == fromCity)).isNotEmpty
                    ? widget.cities.where(((e) => e.name == fromCity)).first.id
                    : null;
            int? toC = widget.cities.where(((e) => e.name == toCity)).isNotEmpty
                ? widget.cities.where(((e) => e.name == toCity)).first.id
                : null;
            if (fromC == null) {
              App.snackBar(
                  body: S.of(context).selectStartingGovernorate,
                  isSucess: false,
                  context: context);
              return;
            }
            if (toC == null) {
              App.snackBar(
                  body: S.of(context).selectDestinationGovernorate,
                  isSucess: false,
                  context: context);
              return;
            }
            if (int.parse(travellersNumberController.text)>32) {
              App.snackBar(
                  body: S.of(context).travNumber,
                  isSucess: false,
                  context: context);
              return;
            }
            isBus
                ? Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) {
                      return BusTripsScr(
                        parameters: GetTripsParameters(
                            date: dateController.text,
                            fromCityId: fromC,
                            numberOfTravers:
                                int.parse(travellersNumberController.text),
                            toCityId: toC,
                            vehicleType: "bus"),
                        cities: widget.cities,
                        citiesNames: syrianCities,
                      );
                    },
                  ))
                : Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) {
                      return CarTripsScr(
                        parameters: GetTripsParameters(
                            date: dateController.text,
                            fromCityId: fromC,
                            numberOfTravers: 0,
                            toCityId: toC,
                            vehicleType: "private car"),
                        cities: widget.cities,
                        citiesNames: syrianCities,
                      );
                    },
                  ));
          },
        ),
        SizedBox(
          height: 15,
        ),
      ],
    );
  }
}
