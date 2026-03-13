import 'package:flutter/material.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/configs/app_font_style.dart';
import 'package:super_app/core/general_widgets/g_widget_app_bar.dart';
import 'package:super_app/core/general_widgets/g_widget_button.dart';
import 'package:super_app/core/general_widgets/g_widget_txt_field.dart';
import 'package:super_app/features/order/widgets/book_info_widgets/book_info_widget_empty.dart';

import '../../../generated/l10n.dart';
import '../../filters/presentation/widgets/filt_widget_options.dart';

class BookInfoScreen extends StatefulWidget {
  const BookInfoScreen(
      {super.key, this.isServices = false, this.isEmpty = false});
  final bool isServices;
  final bool isEmpty;

  @override
  State<BookInfoScreen> createState() => _BookInfoScreenState();
}

class _BookInfoScreenState extends State<BookInfoScreen> {
  int service = -1;
  @override
  Widget build(BuildContext context) {
    return GWidgetAppBar(
        title: S.of(context).BookingInformation,
        isHideDivider: widget.isEmpty,
        isHideTitle: widget.isEmpty,
        widget: Padding(
          padding: EdgeInsets.all(20),
          child: widget.isEmpty
              ? BookInfoWidgetEmpty()
              : ListView(
                  children: [
                    Text(S.of(context).LocationInformationAndSelectedTime,
                        style: AppFontStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold)
                            .getFontStyle()),
                    SizedBox(height: 15),
                    BookLocCard(
                        iconData: Icons.location_on_outlined,
                        text: S.of(context).DubaiSheikhZayedRoad,
                        textDecoration: TextDecoration.underline),
                    SizedBox(height: 15),
                    BookLocCard(
                      iconData: Icons.watch_later_outlined,
                      text: S.of(context).SatJuly05_820PM,
                    ),
                    if (widget.isServices) SizedBox(height: 29),
                    if (widget.isServices)
                      FiltWidgetOptions(
                          padding: 0,
                          title: S.of(context).SelectedService,
                          texts: [
                            S.of(context).Haircut,
                            S.of(context).HairStyling,
                            S.of(context).HairColoring
                          ],
                          showDivider: false,
                          pickedIndex: service,
                          onPress: (index) {
                            setState(() {
                              service = index;
                            });
                          }),
                    SizedBox(height: 29),
                    Text(S.of(context).BookingInformation,
                        style: AppFontStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold)
                            .getFontStyle()),
                    SizedBox(height: 15),
                    GWidgetTxtField(
                      hintTxt: S.of(context).PatientName,
                    ),
                    SizedBox(height: 15),
                    GWidgetTxtField(
                      hintTxt: S.of(context).PhoneNumber,
                    ),
                    SizedBox(height: 25),
                    GWidgetButton(
                      backgroundColor: AppColors.primary,
                      onPressed: () {},
                      text: S.of(context).BookNow,
                    ),
                    SizedBox(height: 20),
                  ],
                ),
        ));
  }
}

class BookLocCard extends StatelessWidget {
  const BookLocCard(
      {super.key,
      required this.iconData,
      required this.text,
      this.textDecoration});
  final IconData iconData;
  final TextDecoration? textDecoration;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white12,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white30),
      ),
      child: Row(
        children: [
          Icon(
            iconData,
            color: Colors.white,
            size: 29,
          ),
          SizedBox(width: 5),
          Text(text,
              style: AppFontStyle(
                      color: Colors.white,
                      textDecoration: textDecoration,
                      fontSize: 14,
                      fontWeight: FontWeight.w400)
                  .getFontStyle()),
        ],
      ),
    );
  }
}
