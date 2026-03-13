import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/core/general_widgets/g_widget_app_bar.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';
import '../../../../core/general_widgets/g_widget_button.dart';

class RateSuccessScr extends StatefulWidget {
  const RateSuccessScr({super.key});

  @override
  State<RateSuccessScr> createState() => _RateSuccessScrState();
}

class _RateSuccessScrState extends State<RateSuccessScr> {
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
        title:S.of(context).addReview,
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
            Text(S.of(context).yourReviewAddedSuccess,
                style: GoogleFonts.roboto(
                  color: isLight ? Colors.black : Colors.white,
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                )),
            SizedBox(
              height: 10,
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
