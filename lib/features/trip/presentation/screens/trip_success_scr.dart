import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/core/general_widgets/g_widget_app_bar.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';
import '../../../../core/general_widgets/g_widget_button.dart';

class TripSuccessScr extends StatefulWidget {
  const TripSuccessScr({super.key});

  @override
  State<TripSuccessScr> createState() => _TripSuccessScrState();
}

class _TripSuccessScrState extends State<TripSuccessScr> {
  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    return WillPopScope(
      onWillPop: ()async{
        return false;
      },
      child: GWidgetAppBar(
        showBackIcon: false,
        onBack: (){

        },
        title: S.of(context).bookingSuccessful,
        widget: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image(
              image: AssetImage(ImgAsset.IllustrationSuccessImage),
              height: 210,
              width: 250,
            ),
            SizedBox(
              height: 10,
            ),
            Text(S.of(context).bookingSuccessful,
                style: GoogleFonts.roboto(
                  color: isLight ? Colors.black : Colors.white,
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                )),
            SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 55),
              child: Text(S.of(context).oneOfOurAgentsWillVisitYou,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.roboto(
                    color: isLight ? Colors.black : Colors.white,
                    fontSize: 14,
                  )),
            ),
            SizedBox(
              height: 20,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: GWidgetButton(
                backgroundColor: AppColors.primary,
                onPressed: () async {
                  await Navigator.pushNamedAndRemoveUntil(
                      context, '/', (route) => false);
                },
                raduis: 85,
                text: S.of(context).contin,
                width: 334,
              ),
            ),
            SizedBox(
              height: 60,
            )
          ],
        ),
      ),
    );
  }
}
