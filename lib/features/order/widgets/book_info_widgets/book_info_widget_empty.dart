import 'package:flutter/material.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/core/general_widgets/g_widget_button.dart';

import '../../../../configs/app_font_style.dart';
import '../../../../core/utils/assets_manager.dart';
import '../../../../generated/l10n.dart';

class BookInfoWidgetEmpty extends StatelessWidget {
  const BookInfoWidgetEmpty({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        child: Column(
      children: [
        SizedBox(height: 25),
        Image.asset(ImgAsset.reservSuccess, width: 280),
        SizedBox(height: 15),
        Text(
          S.of(context).ReservationCompletedSuccessfully,
          textAlign: TextAlign.center,
          style: AppFontStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ).getFontStyle(),
        ),
        SizedBox(height: 35),
        GWidgetButton(
            backgroundColor: AppColors.primary,
            width: double.infinity,
            padding: 0,
            raduis: 25,
            text: S.of(context).Continue,
            onPressed: () => null)
      ],
    ));
  }
}
