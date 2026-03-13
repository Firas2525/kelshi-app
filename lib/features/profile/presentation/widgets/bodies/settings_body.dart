import 'package:flutter/material.dart';

import '../../../../../configs/app_colors.dart';
import '../../../../../configs/app_font_style.dart';
import '../../../../../core/general_widgets/g_widget_drop_cur.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';
import '../profile_widgets/profile_widget_card.dart';

class SettingsBody extends StatelessWidget {
  const SettingsBody(
      {super.key, required this.onLangNavi, required this.onColorSystemNavi});
  final Function() onLangNavi;
  final Function() onColorSystemNavi;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return Column(
      children: [
        ProfileWidgetCard(
            text: S.of(context).Languages,
            imgPath: ImgAsset.global,
            onNavi: onLangNavi),
        SizedBox(height: 10),
        ProfileWidgetCard(
            text: S.of(context).colorsystem,
            imgPath: ImgAsset.sun,
            onNavi: onColorSystemNavi),
        SizedBox(height: 10),
        Container(
          margin: EdgeInsets.only(bottom: 15),
          padding: EdgeInsets.all(15),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: isLight ? Colors.white : Colors.white12,
              border: Border.all(
                color: Colors.white30,
              )),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(S.of(context).select_currency,
                  style: AppFontStyle(fontSize: 15).getFontStyle()),
              SizedBox(height: 10),
              GWidgetDropCur()
            ],
          ),
        )
      ],
    );
  }
}
