import 'package:intl/intl.dart';
import 'package:super_app/app.dart';

import '../../generated/l10n.dart';

class GFunConvert {
  static String convertTimeFormat(String timeString) {
    // Parse the input as 24-hour format
    DateTime dateTime = DateFormat("HH:mm:ss").parse(timeString);

    // Format to 12-hour with AM/PM
    return DateFormat("h a").format(dateTime); // e.g. "1 AM"
  }

  static String convertPriceType(String? priceType) {
    if (priceType == 'Inspection') {
      return S
          .of(App.scaffoldMessengerKey.currentState!.context)
          .inspection_price;
    } else if (priceType == 'Per Meter') {
      return S
          .of(App.scaffoldMessengerKey.currentState!.context)
          .per_meter_price;
    }
    return S.of(App.scaffoldMessengerKey.currentState!.context).TotalPrice;
  }

  static String convertDecimalToCommas(num value) {
    final withComma = NumberFormat('#,##0.##');
    if (value.abs() < 1000) {
      // no commas (and keep decimals naturally)
      return value.toString();
    }
    return withComma.format(value);
  }
}
