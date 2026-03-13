import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/core/general_widgets/g_widget_button.dart';
import 'package:super_app/features/healthcare/data/models/doctor_model.dart';
import 'package:super_app/features/healthcare/domain/usecases/book_clinic.dart';
import 'package:super_app/features/healthcare/presentation/controller/healthcare_bloc.dart';
import 'package:super_app/features/healthcare/presentation/widgets/clinics_widgets/book_clinic_widget.dart';
import 'package:super_app/features/start/domain/usecases/get_business_by_id_uc.dart';
import '../../../../app.dart';
import '../../../../configs/app_colors.dart';
import '../../../../configs/app_font_style.dart';
import '../../../../core/general_widgets/g_widget_call_buttons.dart';
import '../../../../core/general_widgets/g_widget_map.dart';
import '../../../../core/utils/assets_manager.dart';
import '../../../../core/utils/enums.dart';
import '../../../../generated/l10n.dart';
import '../../../start/presentation/widgets/property_start_card.dart';
import '../../../start/presentation/widgets/salon_start_widget_card.dart';
import '../../../user/presentation/screens/login_scr.dart';
import '../widgets/clinics_widgets/clinic_info_widget.dart';
import 'package:intl/intl.dart';

import '../widgets/clinics_widgets/column_clinic_rate_widget.dart';
import '../widgets/images_slider.dart';

Color borderPharColor = Color(0xff979797);
Color cardColor = Color(0xff181A20);

class DoctorInfoScr extends StatefulWidget {
  const DoctorInfoScr({super.key, required this.doctor});

  final DoctorModel doctor;

  @override
  State<DoctorInfoScr> createState() => _DoctorInfoScrState();
}

class _DoctorInfoScrState extends State<DoctorInfoScr> {
  TextEditingController searchController = TextEditingController();
  String selectedDate = "";
  int typeOfServiceIndex = -1;

  @override
  void initState() {
    context.read<HealthcareBloc>().add(GetDoctorByIdEvent(
        getBusinessByIdParameters: GetBusinessByIdParameters(id:widget.doctor!.id.toString() ,type: "doctor")));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    return Scaffold(body:
        BlocBuilder<HealthcareBloc, HealthcareState>(builder: (context, state) {
      if (state.getDoctorByIdState == RequestState.loaded && state.doctor!=null) {
        return Stack(
          children: [
            ListView(
              children: [
                SizedBox(
                    height: 250,
                    child: ImagesSlider(images: [state.doctor!.image ?? ""])),
                SizedBox(
                  height: 20,
                ),
                ClinicInfoWidget(
                  doctor: state.doctor!,
                ),
                SizedBox(
                  height: 10,
                ),
                Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Divider(
                      color: borderPharColor.withOpacity(0.5),
                    )),
                SizedBox(height: 10),
                SizedBox(
                  height: 10,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Text(
                    S.of(context).LocationOnTheMap,
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: isLight ? Colors.black : Colors.white),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(height: 20),
                Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: GWidgetMap(
                      latitude: double.parse(state.doctor!.lat),
                      longitude: double.parse(state.doctor!.lng),
                    )),
                SizedBox(
                  height: 10,
                ),
                Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Divider(
                      color: borderPharColor.withOpacity(0.5),
                    )),
                SizedBox(height: 10),
/*
                SizedBox(height: 10),
                BookClinicWidget(
                  doctorList: [state.doctor!],
                  selectedDate: selectedDate,
                  typeOfServiceIndex: typeOfServiceIndex,
                  onChangeType: (index) {
                    print(index);
                    setState(() {
                      typeOfServiceIndex = index;
                    });
                  },
                  onChangeDate: (index) {
                    print(index);
                    setState(() {
                      final item = state.doctor!.bookingDate[index];
                      String dayName = item.dayName.toString().toLowerCase();
                      item.isClosed
                          ? null
                          :
                      selectedDate =
                          state.doctor!.bookingDate[index].date;
                    });
                  },
                ),*/
                SizedBox(height: 10),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: isLight
                          ? Colors.grey.withValues(alpha: 0.1)
                          : Colors.white12,
                      border: Border.all(
                          color: isLight
                              ? Colors.grey.withValues(alpha: 0.5)
                              : Colors.white24)),
                  child: ColumnClinicRateWidget(
                    doctor: state.doctor!,
                    //doctor:doctor
                  ),
                ),
                SizedBox(height: 95),
              ],
            ),
            if (state.doctor?.phone != null)
              Align(
                  alignment: Alignment.bottomCenter,
                  child:SafeArea(
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        color: Colors.white12,
                        child: GWidgetCallButtons(
                          phone: state.doctor!.phone,
                          height: 45,
                          id: -1,
                          isProp: false,
                          saveLeads: false,

                        ),
                      )))/*
            Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: PropStartCardWidgetButtons(
                      phone: state.doctor!.phone,
                      id: state.doctor!.id,/*
                      onBook: () {
                        if (App.userModel.token==null) {
                          Navigator.pushNamed(context, LoginScr.route);
                        }
                        else if (typeOfServiceIndex == -1) {
                          App.snackBar(
                              body: "please select booking type",
                              isSucess: false);
                        }
                        else if (selectedDate == "") {
                          App.snackBar(
                              body: "please select booking date",
                              isSucess: false);
                        }
                        else {

                         context.read<HealthcareBloc>().add(BookClinicEvent(
                 bookClinicParameters: BookClinicParameters(
                   context,
                     date: selectedDate,
                     doctorId: state.doctor!.id,
                     type:
                     typeOfServiceIndex==1?
                     "home_visit"
                         :
                    state.doctor!.callBooking!=false?
                     "call_booking": "home_visit", phone:App.userModel.user?.phone ?? '',
                     email: App.userModel.user?.email ?? '')));
                        }
                      },  */isProp: false,
                    )))*/
          ],
        );
      } else if (state.getDoctorByIdState == RequestState.loading) {
        return Center(
          child: CircularProgressIndicator(
            color: AppColors.primary,
          ),
        );
      } else {
        return SizedBox();
      }
    }));
  }
}

/// Returns the next DateTime (starting from tomorrow) that matches the provided
/// weekday name (e.g. 'sunday', 'mon', 'thu', etc.). If the name can't be
/// parsed, returns null.
DateTime? _nextDateForWeekday(String weekdayName) {
  if (weekdayName.isEmpty) return null;

  // Map common weekday strings to DateTime weekday integers (Mon=1 .. Sun=7)
  final Map<String, int> map = {
    'monday': DateTime.monday,
    'mon': DateTime.monday,
    'tuesday': DateTime.tuesday,
    'tue': DateTime.tuesday,
    'wednesday': DateTime.wednesday,
    'wed': DateTime.wednesday,
    'thursday': DateTime.thursday,
    'thu': DateTime.thursday,
    'friday': DateTime.friday,
    'fri': DateTime.friday,
    'saturday': DateTime.saturday,
    'sat': DateTime.saturday,
    'sunday': DateTime.sunday,
    'sun': DateTime.sunday,
  };

  int? target = map[weekdayName.toLowerCase()];
  if (target == null) return null;

  DateTime now = DateTime.now();
  // Start from tomorrow
  DateTime cursor =
      DateTime(now.year, now.month, now.day).add(Duration(days: 1));
  for (int i = 0; i < 7; i++) {
    if (cursor.weekday == target) return cursor;
    cursor = cursor.add(Duration(days: 1));
  }
  return null;
}

/// Map a DateTime.weekday integer (1..7) to the full English weekday name.
String _weekdayNameFromInt(int weekday) {
  switch (weekday) {
    case DateTime.monday:
      return 'Monday';
    case DateTime.tuesday:
      return 'Tuesday';
    case DateTime.wednesday:
      return 'Wednesday';
    case DateTime.thursday:
      return 'Thursday';
    case DateTime.friday:
      return 'Friday';
    case DateTime.saturday:
      return 'Saturday';
    case DateTime.sunday:
      return 'Sunday';
    default:
      return '';
  }
}

class DoctorWidget extends StatelessWidget {
  const DoctorWidget({super.key, required this.doctor});

  final DoctorModel doctor;

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    return Padding(
        padding: const EdgeInsets.only(left: 20, right: 20),
        child: Container(
          height: 86,
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color:
                  isLight ? Colors.grey.withValues(alpha: 0.1) : Colors.white12,
              border: Border.all(
                  color: isLight
                      ? Colors.grey.withValues(alpha: 0.5)
                      : Colors.white24)),
          child: Row(
            children: [
              CircleAvatar(
                radius: 25,
                backgroundImage: NetworkImage(doctor.image ?? ""),
              ),
              SizedBox(
                width: 20,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(doctor.name,
                        style: AppFontStyle(
                          color: isLight?Colors.black:Colors.white,
                                fontWeight: FontWeight.w400, fontSize: 16)
                            .getFontStyle()),
                    Text(
                      doctor.description .toString()
                          .replaceAll('&nbsp', ' ').replaceAll('\n', ' ')
                          .replaceAll(';', '').replaceAll('<p>', '').replaceAll('</p>', ''),
                      style: AppFontStyle(
                        fontWeight: FontWeight.w400,

                        color: isLight?Colors.black.withOpacity(0.6):Colors.white.withOpacity(0.6),
                        fontSize: 10,
                      ).getFontStyle(),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              )
            ],
          ),
        ));
  }
}
