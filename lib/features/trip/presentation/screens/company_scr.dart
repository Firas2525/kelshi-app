import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:super_app/app.dart';
import 'package:super_app/features/trip/domain/usecases/get_company_uc.dart';
import 'package:super_app/features/trip/presentation/controller/trip_bloc.dart';
import 'package:super_app/features/trip/presentation/controller/trip_event.dart';
import 'package:super_app/features/trip/presentation/controller/trip_state.dart';
import '../../../../configs/app_colors.dart';
import '../../../../configs/app_locale.dart';
import '../../../../core/utils/assets_manager.dart';
import '../../../../generated/l10n.dart';
import '../../../healthcare/presentation/widgets/images_slider.dart';
import '../../../user/presentation/screens/login_scr.dart';
import '../../domain/usecases/get_trips_search_uc.dart';
import '../widgets/company_widgets/company_contact.dart';
import '../widgets/company_widgets/company_details.dart';
import '../widgets/company_widgets/company_main_details.dart';
import '../widgets/company_widgets/company_services.dart';
import '../widgets/company_widgets/company_stops.dart';
import '../widgets/trip_widgets/trip_inf_widget.dart';
import '../widgets/trip_widgets/trip_widget_txt_field.dart';
import '../widgets/trip_widgets/trips_finction.dart';
import 'bus_traveler_inf_scr.dart';
import 'car_traveler_inf_scr.dart';

Color borderPharColor = Color(0xff979797);
Color cardColor = Color(0xff181A20);

class CompanyScreen extends StatefulWidget {
  const CompanyScreen(
      {super.key, required this.companyId, required this.parameters});

  final int companyId;

  final GetTripsParameters parameters;

  @override
  State<CompanyScreen> createState() => _CompanyScreenState();
}

class _CompanyScreenState extends State<CompanyScreen> {
  TextEditingController searchController = TextEditingController();
  TextEditingController dateController = TextEditingController();

  @override
  void initState() {
    dateController.text = DateTime.now().toString().substring(0, 11);

    context.read<CompanyBloc>().add(GetCompanyEvent(
        parameters: GetCompanyParameters(
            companyId: widget.companyId,
            date: DateTime.now().toString().substring(0, 11))));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    final localeController =
        LocaleControllerProvider.of(App.scaffoldMessengerKey.currentContext!);
    final langCode = localeController.locale.languageCode;
    return Scaffold(
      body: BlocBuilder<CompanyBloc, CompanyState>(builder: (context, state) {
        if (state is CompanyLoaded) {
          return ListView(
            children: [
              SizedBox(
                  height: 250,
                  child: ImagesSlider(images: state.company.images,isCompany: true,)),
              SizedBox(
                height: 20,
              ),
              CompanyDetails(company: state.company),
              CompanyServices(company: state.company),
              CompanyStops(company: state.company),
              CompanyMainDetails(company: state.company),
              CompanyContact(company: state.company),
              SizedBox(
                height: 20,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 30),
                child: Text(
                  S.of(context).CompanyTrips,
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: isLight ? Colors.black : Colors.white),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 30),
                child: Text(
                  S.of(context).tripDate,
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: isLight ? Colors.black : Colors.white),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: TripDatePickerField(
                  controller: dateController,
                  function: () {
                    context.read<CompanyBloc>().add(GetCompanyEvent(
                        parameters: GetCompanyParameters(
                            companyId: state.company.id,
                            date: dateController.text)));
                  },
                ),
              ),
              SizedBox(
                height: 20,
              ),
              for (int index = 0; index < state.company.trips.length; index++)
                Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: TripInfWidget(
                      parameters: widget.parameters,
                      function: () async {
                        if (App.userModel.token == null) {
                          await Navigator.pushNamed(context, LoginScr.route);
                          return;
                        }
                        if (state.company.trips[index].seatsAvailable > 6) {
                          context
                              .read<TripsBloc>()
                              .add(BusReadyToBookRequested([], []));

                          Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) {
                              return BusTravelerInfScr(
                                tripId: state.company.trips[index].id,
                                date: dateController.text,
                                numberOfTravelers:
                                    widget.parameters.numberOfTravers,
                                reservedSeats:
                                    state.company.trips[index].reservedSeats,
                                parameters: GetTripsParameters(
                                    date: dateController.text,
                                    fromCityId: state
                                        .company.trips[index].route.fromCity.id,
                                    numberOfTravers:
                                        widget.parameters.numberOfTravers,
                                    toCityId: state
                                        .company.trips[index].route.toCity.id,
                                    vehicleType: state.company.trips[index]
                                                .availableSeats >
                                            6
                                        ? "bus"
                                        : "private car"),
                                trip: state.company.trips[index],
                              );
                            },
                          ));
                        } else {
                          Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) {
                              return CarTravelerInfScr(
                                tripId: state.company.trips[index].id,
                                date:
                                    DateTime.now().toString().substring(0, 11),
                                parameters: widget.parameters,
                                trip: state.company.trips[index],
                              );
                            },
                          ));
                        }
                      },
                      image: ImgAsset.bus3Icon,
                      startDate: TripsFunction.calculateArrivalTime(
                          state.company.trips[index].departureTime,
                          0,
                          langCode == "ar" ? "ar" : "en"),
                      endDate: TripsFunction.calculateArrivalTime(
                          state.company.trips[index].departureTime,
                          state.company.trips[index].route.duration,
                          langCode == "ar" ? "ar" : "en"),
                      availableSeats: state.company.trips[index].availableSeats,
                      price: state.company.trips[index].price,
                      isBus: state.company.trips[index].seatsAvailable > 6,
                      companyName: state.company.trips[index].company.name,
                      carType:
                          "${state.company.trips[index].route.vehicleType} ${state.company.trips[index].route.vehicleModel}",
                      isComplete: !state.company.trips[index].canBook,
                      companyId: state.company.trips[index].company.id,
                      trip: state.company.trips[index],
                    )),
              SizedBox(
                height: 30,
              )
            ],
          );
        } else {
          return Center(
            child: CircularProgressIndicator(
              color: AppColors.primary,
            ),
          );
        }
      }),
    );
  }
}

class TripDatePickerField extends StatefulWidget {
  const TripDatePickerField(
      {super.key, required this.controller, required this.function});

  final TextEditingController controller;
  final Function function;

  @override
  State<TripDatePickerField> createState() => _TripDatePickerFieldState();
}

class _TripDatePickerFieldState extends State<TripDatePickerField> {
  Future<void> _pickDate(BuildContext context) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: today,
      //TODO change to today
      firstDate: today,
      lastDate: DateTime(2100),
      builder: (context, child) {
        final isLight = ThemeControllerProvider.of(context).isLight;
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColors.primary,
              onPrimary: Colors.white,
              onSurface: Colors.black,
              surface: Colors.white,
            ),
            dialogBackgroundColor: isLight ? Colors.white : Colors.black,
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: AppColors.primary, // button text color
              ),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      final formatted = DateFormat('yyyy-MM-dd', 'en').format(picked);
      setState(() {
        widget.controller.text = formatted;
      });
      widget.function();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _pickDate(context),
      child: AbsorbPointer(
        child: TripWidgetTxtField(
          hintTxt: S.of(context).selectDate,
          imgPath: ImgAsset.calendarIcon,
          controller: widget.controller,
        ),
      ),
    );
  }
}
