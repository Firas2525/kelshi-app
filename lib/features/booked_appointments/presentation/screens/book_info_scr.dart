import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/configs/app_font_style.dart';
import 'package:super_app/core/general_widgets/g_widget_app_bar.dart';
import 'package:super_app/core/general_widgets/g_widget_button.dart';
import 'package:super_app/core/general_widgets/g_widget_txt_field.dart';
import 'package:super_app/generated/l10n.dart';
import '../../../filters/presentation/widgets/filt_widget_options.dart';

class BookInfoScr extends StatelessWidget {
  const BookInfoScr(
      {super.key,
      this.onBack,
      required this.location,
      required this.dateTime,
      required this.service,
      required this.serviceType,
      required this.onBook,
      required this.isLoading,
      required this.email,
      required this.phone,
      this.bottomwidget});
  final Function()? onBack;
  final String location;
  final DateTime dateTime;
  final String service;
  final String serviceType;
  final bool isLoading;
  final Function() onBook;
  final TextEditingController email;
  final TextEditingController phone;
  final Widget? bottomwidget;
  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return GWidgetAppBar(
      title: S.of(context).BookingInformation,
      onBack: onBack,
      widget: Container(
        width: double.infinity,
        margin: EdgeInsets.symmetric(horizontal: 15),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20),
                Text(S.of(context).LocationInformationAndSelectedTime,
                    style:
                        AppFontStyle(fontWeight: FontWeight.w600, fontSize: 16)
                            .getFontStyle()),
                SizedBox(height: 19),
                GWidgetTxtField(
                    hintTxt: '',
                    title: S.of(context).location,
                    enabled: false,
                    controller: TextEditingController(text: location),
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
                        text: DateFormat('E-MMM').format(dateTime)),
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
                    style:
                        AppFontStyle(fontWeight: FontWeight.w600, fontSize: 16)
                            .getFontStyle()),
                SizedBox(height: 19),
                GWidgetTxtField(
                    hintTxt: '', title: S.of(context).Email, controller: email),
                SizedBox(height: 14),
                GWidgetTxtField(
                    hintTxt: '',
                    title: S.of(context).PhoneNumber,
                    isDigitsOnly: true,
                    controller: phone),
                SizedBox(height: 15),
                if (bottomwidget != null) bottomwidget!,
                if (serviceType.isNotEmpty)
                  FiltWidgetOptions(
                    title: S.of(context).selected_services_types,
                    texts: [serviceType],
                    pickedIndex: 0,
                    padding: 0,
                    onPress: (index) {},
                  ),
                FiltWidgetOptions(
                  title: S.of(context).SelectedService,
                  texts: [service],
                  pickedIndex: 0,
                  padding: 0,
                  onPress: (index) {},
                ),
                SizedBox(height: 25),
                GWidgetButton(
                    width: double.infinity,
                    isLoading: isLoading,
                    raduis: 40,
                    backgroundColor: AppColors.primary,
                    text: S.of(context).BookNow,
                    onPressed: onBook),
                SizedBox(height: 35)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
