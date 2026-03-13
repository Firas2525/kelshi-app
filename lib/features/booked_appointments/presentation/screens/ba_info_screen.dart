import 'package:flutter/material.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/configs/app_font_style.dart';
import 'package:super_app/core/general_widgets/g_widget_app_bar.dart';
import 'package:super_app/core/general_widgets/g_widget_button.dart';
import 'package:super_app/core/general_widgets/g_widget_txt_field.dart';
import 'package:super_app/features/filters/presentation/widgets/filt_widget_options.dart';

import '../../../../generated/l10n.dart';

class BaInfoScreen extends StatelessWidget {
  const BaInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GWidgetAppBar(
        title: S.of(context).BookingInformation,
        widget: Container(
          padding: EdgeInsets.all(20),
          child: ListView(
            children: [
              // GWidgetDates(showStatus: false),
              SizedBox(height: 35),
              Padding(
                padding: EdgeInsets.only(bottom: 25),
                child: FiltWidgetOptions(
                    title: S.of(context).ChooseServiceYouWant,
                    padding: 0,
                    showDivider: false,
                    texts: [
                      S.of(context).Haircut,
                      S.of(context).HairStyling,
                      S.of(context).HairColoring,
                      S.of(context).Makeup,
                      S.of(context).Massage,
                      S.of(context).SkinCare,
                      S.of(context).BeardGrooming,
                      S.of(context).BridalServices,
                      S.of(context).WaxingAndHairRemoval,
                      S.of(context).Henna,
                      S.of(context).NailServices,
                      S.of(context).FacialTreatments
                    ],
                    pickedIndex: -1,
                    onPress: (index) => null),
              ),
              Text(S.of(context).PersonalInformation,
                  style: AppFontStyle(fontSize: 15).getFontStyle()),
              SizedBox(height: 20),
              GWidgetTxtField(hintTxt: S.of(context).PatientName),
              SizedBox(height: 15),
              GWidgetTxtField(hintTxt: S.of(context).PhoneNumber),
              SizedBox(height: 25),
              GWidgetButton(
                backgroundColor: AppColors.primary,
                padding: 5,
                raduis: 40,
                onPressed: () => null,
                text: S.of(context).SaveChanges,
              ),
              SizedBox(height: 15),
              GWidgetButton(
                backgroundColor: Colors.transparent,
                onPressed: () => null,
                padding: 5,
                raduis: 40,
                border: Border.all(
                  color: AppColors.primary,
                ),
                text: S.of(context).CancelReservation,
                colorText: AppColors.primary,
              ),
              SizedBox(height: 25),
            ],
          ),
        ));
  }
}
