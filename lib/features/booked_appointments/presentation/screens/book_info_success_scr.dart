import 'package:flutter/material.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/configs/app_font_style.dart';
import 'package:super_app/core/general_widgets/g_widget_app_bar.dart';
import 'package:super_app/core/general_widgets/g_widget_button.dart';
import 'package:super_app/core/utils/assets_manager.dart';

import '../../../../generated/l10n.dart';

class BookInfoSuccessScr extends StatelessWidget {
  const BookInfoSuccessScr({super.key});
  static const route = '/BookInfoSuccessScr';

  @override
  Widget build(BuildContext context) {
    return GWidgetAppBar(
        title: '',
        widget: Padding(
          padding: EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            children: [
              SizedBox(height: 40),
              Image.asset(
                ImgAsset.reservSuccess,
                width: 260,
              ),
              SizedBox(height: 25),
              Text(
                S.of(context).ReservationCompletedSuccessfully,
                textAlign: TextAlign.center,
                style: AppFontStyle(fontSize: 18, fontWeight: FontWeight.bold)
                    .getFontStyle(),
              ),
              SizedBox(height: 25),
              GWidgetButton(
                  width: double.infinity,
                  raduis: 40,
                  text: S.of(context).Continue,
                  backgroundColor: AppColors.primary,
                  onPressed: () {
                    Navigator.pop(context);
                  })
            ],
          ),
        ));
  }
}
