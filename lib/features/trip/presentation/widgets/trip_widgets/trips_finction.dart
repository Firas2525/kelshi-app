import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../../configs/app_colors.dart';
import '../../../../../generated/l10n.dart';

class TripsFunction {
  static String getOrderLabel(int index, BuildContext context) {
    final lang = Localizations.localeOf(context).languageCode;
    if (lang == 'ar') {
      switch (index) {
        case 0:
          return 'المسافر الأول';
        case 1:
          return 'المسافر الثاني';
        case 2:
          return 'المسافر الثالث';
        case 3:
          return 'المسافر الرابع';
        case 4:
          return 'المسافر الخامس';
        default:
          return 'المسافر رقم ${index + 1}';
      }
    } else {
      switch (index) {
        case 0:
          return 'Traveler First';
        case 1:
          return 'Traveler Second';
        case 2:
          return 'Traveler Third';
        case 3:
          return 'Traveler Fourth';
        case 4:
          return 'Traveler Fifth';
        default:
          return 'Traveler #${index + 1}';
      }
    }
  }

  static String calculateArrivalTime(
      String departureTime, int durationMinutes, String locale) {
    durationMinutes=durationMinutes*60;
    // تقسيم وقت الانطلاق HH:mm:ss
    final parts = departureTime.split(':');
    final hour = int.parse(parts[0]);
    final minute = int.parse(parts[1]);
    final second = parts.length > 2 ? int.parse(parts[2]) : 0;

    // وقت الانطلاق
    final departureDateTime = DateTime(0, 1, 1, hour, minute, second);

    // وقت الوصول
    final arrivalDateTime =
        departureDateTime.add(Duration(minutes: durationMinutes));

    if (locale == "ar") {
      // صيغة 12 ساعة مع AM/PM
      final format = DateFormat('hh:mm a', 'en');
      String formatted = format.format(arrivalDateTime);

      // استبدال AM/PM بالعربية
      if (formatted.contains("AM")) {
        formatted = formatted.replaceAll("AM", "صباحًا");
      } else if (formatted.contains("PM")) {
        formatted = formatted.replaceAll("PM", "مساءً");
      }
      return formatted;
    } else {
      // افتراضي: إنكليزي مع AM/PM
      return DateFormat('hh:mm a', 'en').format(arrivalDateTime);
    }
  }

  static String monthShort(int month) {
    const months = [
      '',
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return months[month];
  }
}
