import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:super_app/core/utils/enums.dart';

import '../../../../../app.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../configs/app_font_style.dart';
import '../../../../../core/general_widgets/g_widget_button.dart';
import '../../../../../generated/l10n.dart';
import '../../../../filters/presentation/widgets/filt_widget_options.dart';
import '../../../../trip/presentation/screens/trip_success_scr.dart';
import '../../../data/models/doctor_model.dart';
import '../../../domain/usecases/book_clinic.dart';
import '../../controller/healthcare_bloc.dart';

class BookClinicWidget extends StatefulWidget {
   const BookClinicWidget({super.key, required this.doctorList,
     required this.selectedDate,
     required this.typeOfServiceIndex, required this.onChangeDate, required this.onChangeType});
  final String selectedDate;
  final int typeOfServiceIndex;
   final Function onChangeDate;
   final Function onChangeType;
  final List<DoctorModel> doctorList;

  @override
  State<BookClinicWidget> createState() => _BookClinicWidgetState();
}

class _BookClinicWidgetState extends State<BookClinicWidget> {

  @override
  Widget build(BuildContext context) {

    final isLight = ThemeControllerProvider.of(context).isLight;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: isLight ? Colors.grey.withValues(alpha: 0.1) : Colors.white12,
          border: Border.all(
              color: isLight
                  ? Colors.grey.withValues(alpha: 0.5)
                  : Colors.white24)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 20,
          ),
          Padding(   padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: FiltWidgetOptions(
              showDivider:
                  false,
              title:S.of(context).selectBookType,
              texts: [
                if(widget.doctorList[0].callBooking)  S.of(context).bookOnPhone,
                if(widget.doctorList[0].homeVisit) S.of(context).homeVisit
              ],
              pickedIndex: widget.typeOfServiceIndex,
              padding: 0,
              onPress: (index) {
                widget.onChangeType(index);
              },
            ),
          ),
          SizedBox(
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(S.of(context).ChooseTheDayYouWantToBook,
                    style: AppFontStyle(fontSize: 14).getFontStyle()),
                SizedBox(
                  width: 102,
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          SizedBox(
            height: 135,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Builder(builder: (context) {
                // Prepare working times starting from tomorrow
                final original = widget.doctorList[0].workingTimes;
                List reordered = List.from(original);

                // Get tomorrow's weekday name in lowercase (e.g. 'sunday')
                final int tomWeekday =
                    DateTime.now().add(Duration(days: 1)).weekday;
                final String tomName =
                    _weekdayNameFromInt(tomWeekday).toLowerCase();

                int startIndex = reordered.indexWhere((wm) {
                  final name = wm.day.toString().toLowerCase();
                  if (name == tomName) return true;
                  if (name.startsWith(tomName.substring(0, 3))) return true;
                  return false;
                });

                if (startIndex > 0) {
                  reordered = [
                    ...reordered.sublist(startIndex),
                    ...reordered.sublist(0, startIndex)
                  ];
                }

                return ListView.separated(
                  scrollDirection: Axis.horizontal,
                  separatorBuilder: (context, index) => SizedBox(
                    width: 5,
                  ),
                  itemCount: widget.doctorList[0].bookingDate.length,
                  itemBuilder: (context, i) {
                    final item = widget.doctorList[0].bookingDate[i];
                    String dayName = item.dayName.toString().toLowerCase();

                    return GestureDetector(
                      onTap: () {
                         widget.onChangeDate(i);
                      },
                      child: Container(
                        width: 100,
                        decoration: BoxDecoration(
                            border:   widget.selectedDate == widget.doctorList[0].bookingDate[i].date
                                ? Border.all(color: isLight?Colors.black:Colors.white)
                                : null,
                            borderRadius: BorderRadius.circular(10)),
                        child: Column(
                          children: [
                            Expanded(
                                child: Container(
                              width: 100,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(10),
                                  topRight: Radius.circular(10),
                                ),
                                color: AppColors.primary,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(item.dayName,
                                      style: AppFontStyle(
                                              fontSize: 12, color: Colors.black)
                                          .getFontStyle()),
                                  Text(item.date,
                                      style: AppFontStyle(
                                              fontSize: 12, color: Colors.black)
                                          .getFontStyle()),
                                ],
                              ),
                            )),
                            Expanded(
                                child: Container(
                              width: 100,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  bottomRight: Radius.circular(10),
                                  bottomLeft: Radius.circular(10),
                                ),
                                color: Color(0xff979797),
                              ),
                              child: item.isClosed
                                  ? Center(
                                      child: Text("closed",
                                          style: AppFontStyle(
                                                  fontSize: 12,
                                                  color: Colors.black)
                                              .getFontStyle()),
                                    )
                                  :
                              Center(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                  child: Text(
                                      "${item.timeInfo}",
                                      textAlign: TextAlign.center,
                                      style: AppFontStyle(

                                          fontSize: 12,
                                          color: Colors.black)
                                          .getFontStyle()),
                                ),
                              ),
                            )),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
          ),
          /*SizedBox(height: 20),
          Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: BlocConsumer<HealthcareBloc, HealthcareState>(
                  listener: (context, state) {
                if (state.healthcareState == RequestState.loaded &&
                    state.bookState == RequestState.loaded) {
                  Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) {
                      return TripSuccessScr();
                    },
                  ));
                }
              }, builder: (context, state) {
                if (state.healthcareState == RequestState.loading) {
                  return GWidgetButton(
                    backgroundColor: AppColors.primary,
                    onPressed: () {},
                    isLoading: true,
                    width: 500,
                    text: S.of(context).BookNow,
                    raduis: 85,
                  );
                } else {
                  return GWidgetButton(
                    backgroundColor: AppColors.primary,
                    onPressed: () {
                    },
                    width: 500,
                    text: S.of(context).bookNow,
                    raduis: 85,
                  );
                }
              })),*/
          SizedBox(height: 30),
        ],
      ),
    );
  }
}

DateTime? _nextDateForWeekday(String weekdayName) {
  if (weekdayName.isEmpty) return null;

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
