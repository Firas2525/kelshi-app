import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:super_app/features/trip/presentation/screens/trip_success_scr.dart';
import '../../../../app.dart';
import '../../../../configs/app_colors.dart';
import '../../../../configs/app_font_style.dart';
import '../../../../core/general_widgets/g_widget_app_bar.dart';
import '../../../../core/general_widgets/g_widget_button.dart';
import '../../../../core/general_widgets/g_widget_txt_field.dart';
import '../../../../generated/l10n.dart';

class BookingClinicScr extends StatefulWidget {
  const BookingClinicScr({super.key});

  @override
  State<BookingClinicScr> createState() => _BookingClinicScrState();
}

class _BookingClinicScrState extends State<BookingClinicScr> {
  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    return Scaffold(
        body: GWidgetAppBar(
      title: S.of(context).bookingDetails,
      widget: ListView(
        padding: EdgeInsets.symmetric(horizontal: 20),
        children: [
          SizedBox(height: 20),
          Text(S.of(context).LocationInformationAndSelectedTime,
              style: AppFontStyle(fontWeight: FontWeight.w600, fontSize: 16)
                  .getFontStyle()),
          SizedBox(height: 19),
          GWidgetTxtField(
              hintTxt: '',
              title: S.of(context).location,
              enabled: false,
              controller: TextEditingController(text: "location"),
              widget: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5),
                  child: Icon(
                    Icons.location_on_outlined,
                    color: isLight
                        ? Colors.grey[400]
                        : Colors.white.withValues(alpha: 0.69),
                    size: 34,
                  ))),
          SizedBox(height: 14),
          GWidgetTxtField(
              hintTxt: '',
              title: S.of(context).selected_day,
              enabled: false,
              controller: TextEditingController(
                  text: DateFormat('E-MMM').format(DateTime(00))),
              widget: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5),
                  child: Icon(
                    Icons.watch_later_outlined,
                    color: isLight
                        ? Colors.grey[400]
                        : Colors.white.withValues(alpha: 0.69),
                    size: 34,
                  ))),
          SizedBox(height: 25),
          Text(S.of(context).BookingInformation,
              style: AppFontStyle(fontWeight: FontWeight.w600, fontSize: 16)
                  .getFontStyle()),
          SizedBox(height: 19),
          GWidgetTxtField(
            hintTxt: '',
            title: S.of(context).UserName,
            enabled: false,
            controller:
                TextEditingController(text: App.userModel.user?.name ?? ''),
          ),
          SizedBox(height: 14),
          GWidgetTxtField(
            hintTxt: '',
            title: S.of(context).PhoneNumber,
            enabled: false,
            controller:
                TextEditingController(text: App.userModel.user?.phone ?? ''),
          ),
          SizedBox(height: 14),
          GWidgetTxtField(
            hintTxt: '',
            title: S.of(context).Email,
            enabled: false,
            controller:
                TextEditingController(text: App.userModel.user?.email ?? ''),
          ),
          SizedBox(height: 25),
          GWidgetButton(
              width: double.infinity,
              isLoading: false,
              raduis: 40,
              backgroundColor: AppColors.primary,
              text: S.of(context).BookNow,
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => TripSuccessScr(),
                ));
              }),
          SizedBox(height: 35)
        ],
      ),
    ));
  }
}
