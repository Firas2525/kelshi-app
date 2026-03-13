import 'package:flutter/material.dart';

import '../../../../configs/app_colors.dart';
import '../../../../core/utils/assets_manager.dart';
import '../../../../generated/l10n.dart';
import '../../data/models/trip_model.dart';
import '../../domain/usecases/get_trips_search_uc.dart';
import 'dashed_line_vertical.dart';

class StopsWidget extends StatefulWidget {
  const StopsWidget({super.key, required this.trip, required this.parameters});

  final TripModel trip;
  final GetTripsParameters parameters;

  @override
  State<StopsWidget> createState() => _StopsWidgetState();
}

class _StopsWidgetState extends State<StopsWidget> {
  bool showStops = false;

  // ------------------ 🔥 دوال الوقت الجديدة --------------------

  /// تحويل وقت بصيغة String إلى DateTime
  DateTime parseTime(String time) {
    // time مثل "14:30"
    final parts = time.split(':');
    return DateTime(0, 1, 1, int.parse(parts[0]), int.parse(parts[1]));
  }

  /// صياغة الوقت بنظام 12 ساعة مع AM / PM
  String formatTime12h(DateTime time) {
    int hour = time.hour % 12 == 0 ? 12 : time.hour % 12;
    String minute = time.minute.toString().padLeft(2, '0');
    String period = time.hour >= 12 ? "PM" : "AM";
    return "$hour:$minute $period";
  }

  /// حساب وقت الوصول
  String getArrivalTime() {
    // مدة الرحلة بالساعات => نحولها إلى دقائق
    double durationHours = double.parse("${widget.trip.route.duration}");
    int minutes = (durationHours * 60).round();

    DateTime departure = parseTime(widget.trip.departureTime);
    DateTime arrival = departure.add(Duration(minutes: minutes));

    return formatTime12h(arrival);
  }

  /// تنسيق وقت الانطلاق بنفس نظام AM/PM
  String getDepartureFormatted() {
    return formatTime12h(parseTime(widget.trip.departureTime));
  }

  // ---------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: isLight ? Colors.grey.withValues(alpha: 0.1) : Colors.white12,
        border: Border.all(
          color: isLight ? Colors.grey.withValues(alpha: 0.5) : Colors.white24,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 10),

          // التاريخ
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Text(
              " ${widget.parameters.date}",
              style: TextStyle(
                  fontSize: 18.5,
                  fontWeight: FontWeight.w400,
                  color: isLight ? Colors.black : Colors.white),
              overflow: TextOverflow.ellipsis,
            ),
          ),

          SizedBox(height: 10),

          // المدة
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Row(
              children: [
                Image.asset(
                  ImgAsset.clockImage,
                  height: 24.5,
                  width: 24.5,
                  color: isLight
                      ? Colors.black.withOpacity(0.6)
                      : Colors.white.withOpacity(0.6),
                ),
                SizedBox(width: 5),
                Text(
                  "${S.of(context).Duration} : ${widget.trip.route.duration} ${S.of(context).hrs}",
                  style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w400,
                      color: isLight
                          ? Colors.black.withOpacity(0.6)
                          : Colors.white.withOpacity(0.6)),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),

          Divider(color: Color(0xffA5A5A5)),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Row(
              children: [
                Column(
                  children: [
                    CircleAvatar(
                      backgroundColor: AppColors.primary,
                      radius: 12,
                    ),
                    DashedLineVertical(
                      color: AppColors.primary,
                      dashWidth: 4,
                      dashSpace: 4,
                      height: showStops
                          ? 30.0 + (25 * widget.trip.stops.length)
                          : 30.0,
                    ),
                    CircleAvatar(
                      backgroundColor: AppColors.primary,
                      radius: 12,
                    ),
                  ],
                ),
                SizedBox(width: 20),
                Expanded(
                  child: Column(
                    children: [
                      // ------------------- نقطة الانطلاق -------------------
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            widget.trip.route.fromCity.name,
                            style: TextStyle(
                                fontSize: 16.5,
                                fontWeight: FontWeight.w400,
                                color: AppColors.primary),
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            getDepartureFormatted(), // ← ← التوقيت الجديد
                            style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w400,
                                color: isLight ? Colors.black : Colors.white),
                          ),
                        ],
                      ),

                      SizedBox(height: 5),

                      GestureDetector(
                        onTap: () {
                          setState(() {
                            showStops = !showStops;
                          });
                        },
                        child: Row(
                          children: [
                            Text(
                              "${widget.trip.stops.length} ${S.of(context).Stop}",
                              style: TextStyle(
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w400,
                                  color: isLight ? Colors.black : Colors.white),
                            ),
                            SizedBox(width: 15),
                            Icon(showStops
                                ? Icons.keyboard_arrow_up
                                : Icons.keyboard_arrow_down)
                          ],
                        ),
                      ),

                      // ------------------- محطات التوقف -------------------
                      for (int index = 0;
                          index < widget.trip.stops.length;
                          index++)
                        showStops
                            ? Column(
                                children: [
                                  SizedBox(height: 5),
                                  Row(
                                    children: [
                                      Container(
                                        width: 20,
                                        child: Divider(
                                          color: Color(0xffA5A5A5),
                                          height: 5,
                                          thickness: 1,
                                        ),
                                      ),
                                      CircleAvatar(
                                        backgroundColor: Color(0xffA5A5A5),
                                        radius: 4,
                                      ),
                                      SizedBox(width: 10),
                                      Expanded(
                                        child: Text(
                                          widget.trip.stops[index].name,
                                          style: TextStyle(
                                              fontSize: 12.5,
                                              fontWeight: FontWeight.w400,
                                              color: Color(0xffA5A5A5)),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      SizedBox(width: 30),
                                      Text(
                                        "${widget.trip.stops[index].duration} ${S.of(context).min}",
                                        style: TextStyle(
                                          fontSize: 12.5,
                                          fontWeight: FontWeight.w400,
                                          color: Colors.white.withOpacity(0.6),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              )
                            : SizedBox(),

                      SizedBox(height: 5),

                      // ------------------- نقطة الوصول -------------------
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            widget.trip.route.toCity.name,
                            style: TextStyle(
                                fontSize: 16.5,
                                fontWeight: FontWeight.w400,
                                color: AppColors.primary),
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            getArrivalTime(), // ← ← وقت الوصول الجديد
                            style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w400,
                                color: isLight ? Colors.black : Colors.white),
                          ),
                        ],
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),

          Divider(color: Color(0xffA5A5A5)),

          SizedBox(height: 10),

          // ------------------- الخدمات -------------------
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Text(
              S.of(context).Services,
              style: TextStyle(
                  fontSize: 18.5,
                  fontWeight: FontWeight.w400,
                  color: isLight ? Colors.black : Colors.white),
            ),
          ),

          SizedBox(height: 10),
          widget.trip.company.services.isEmpty?
          Padding(padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              S.of(context).noItems,
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: isLight?Colors.black.withOpacity(0.6):Colors.white.withOpacity(0.6)),
              overflow: TextOverflow.ellipsis,
            ),
          ):
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.start,
            children: List.generate(
              widget.trip.company.services.length,
              (index) => Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(width: 10),
                  Image.asset(
                    ImgAsset.bus3Icon,
                    height: 24.5,
                    width: 24.5,
                    color: isLight
                        ? Colors.black.withOpacity(0.6)
                        : Colors.white.withOpacity(0.6),
                  ),
                  SizedBox(width: 5),
                  Text(
                    widget.trip.company.services[index].name ?? "",
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w400,
                      color: isLight
                          ? Colors.black.withOpacity(0.6)
                          : Colors.white.withOpacity(0.6),
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: 10),
        ],
      ),
    );
  }
}
