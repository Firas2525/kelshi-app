import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:super_app/features/trip/presentation/widgets/bus_widgets/traveler_name_column.dart';
import '../../../../../app.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../core/general_widgets/g_widget_button.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';
import '../../controller/trip_state.dart';
import '../trip_widgets/trip_widget_txt_field.dart';
import '../trip_widgets/trips_finction.dart';

class BusTravelersInfListView extends StatelessWidget {
  const BusTravelersInfListView(
      {super.key,
      required this.state,
      required this.phoneController,
      required this.nameControllers,
      required this.emailController,
      required this.number});

  final TripsState state;
  final TextEditingController phoneController;
  final TextEditingController emailController;
  final List<TextEditingController> nameControllers;
  final int number;

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    return Column(crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 10,
        ),
        Divider(
          color: AppColors.textColor.withOpacity(0.5),
        ),
        SizedBox(
          height: 10,
        ),
        Text(S.of(context).phoneNumber,
            style: GoogleFonts.roboto(
              color: isLight ? Colors.black : Colors.white,
              fontWeight: FontWeight.w500,
              fontSize: 12,
            )),
        SizedBox(
          height: 10,
        ),
        TripWidgetTxtField(
          hintTxt: S.of(context).phoneNumber,
          imgPath: ImgAsset.callIcon,
          controller: phoneController,
        ),
        SizedBox(
          height: 10,
        ),
        Text(S.of(context).Email,
            style: GoogleFonts.roboto(
              color: isLight ? Colors.black : Colors.white,
              fontWeight: FontWeight.w500,
              fontSize: 12,
            )),
        SizedBox(
          height: 10,
        ),
        TripWidgetTxtField(
          hintTxt: S.of(context).Email,
          imgPath: ImgAsset.callIcon,
          controller: emailController,
        ),
        SizedBox(
          height: 10,
        ),
        Divider(
          color: AppColors.textColor.withOpacity(0.5),
        ),
        SizedBox(
          height: 10,
        ),
        for (int index = 0; index < number; index++)
          TravelerNameColumn(
            index: index,
            nameControllers: nameControllers,
          ),/*
        SizedBox(
          height: 5,
        ),
        GWidgetButton(
          backgroundColor: AppColors.primary,
          onPressed: () {
            // Validation
            for (int i = 0; i < nameControllers.length; i++) {
              if (nameControllers[i].text.trim().isEmpty) {
                App.snackBar(
                  body:
                      '${TripsFunction.getOrderLabel(i, context)}: ${S.of(context).fullName} ${S.of(context).CityRequired}',
                  isSucess: false,
                  context: context,
                );
                return;
              } else if (phoneController.text == ""||
                  emailController.text == "") {
                App.snackBar(
                  body:
                      "all fields are required",
                  isSucess: false,
                  context: context,
                );
                return;
              }
            }
            List<String> names = [];
            for (int i = 0; i < nameControllers.length; i++) {
              names.add(nameControllers[i].text);
            }
            state.names = names;
            state.phone = phoneController.text;
            state.email=emailController.text;
            Navigator.of(context).pop();
          },
          text: S.of(context).BookNow,
        ),*/
        SizedBox(
          height: 10,
        ),
        Divider(
          color: AppColors.textColor.withOpacity(0.5),
        ),
        SizedBox(
          height: 10,
        )
      ],
    );
  }
}
