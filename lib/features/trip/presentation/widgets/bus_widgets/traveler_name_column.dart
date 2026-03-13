import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../core/general_widgets/g_widget_txt_field.dart';
import '../../../../../generated/l10n.dart';
import '../trip_widgets/trips_finction.dart';

class TravelerNameColumn extends StatelessWidget {
  const TravelerNameColumn(
      {super.key, required this.index, required this.nameControllers});

  final int index;
  final List<TextEditingController> nameControllers;

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(TripsFunction.getOrderLabel(index, context),
            style: GoogleFonts.roboto(
              color: isLight ? Colors.black : Colors.white,
              fontWeight: FontWeight.w500,
              fontSize: 14,
            )),
        SizedBox(height: 10),
        Text(S.of(context).fullName,
            style: GoogleFonts.roboto(
              color: isLight ? Colors.black : Colors.white,
              fontWeight: FontWeight.w500,
              fontSize: 12,
            )),
        SizedBox(height: 10),
        GWidgetTxtField(
          hintTxt: S.of(context).fullName,
          controller: nameControllers[index],
        ),
        SizedBox(height: 15),
      ],
    );
  }
}
