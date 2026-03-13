import 'package:flutter/material.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/configs/app_font_style.dart';
import 'package:super_app/core/general_widgets/g_widget_app_bar.dart';
import 'package:super_app/core/utils/assets_manager.dart';
import 'package:super_app/features/notifications/widgets/tech_widgets/tech_widget_msg.dart';

import '../../../app.dart';
import '../../../generated/l10n.dart';

class TechScreen extends StatelessWidget {
  const TechScreen({super.key});
  static const route = '/TechScreen';

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return GWidgetAppBar(
        title: S.of(context).ContactTechnicalSupport,
        widget: Container(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              Expanded(
                  child: ListView(
                children: [
                  Align(
                      alignment: Alignment.center,
                      child: Text('12/5/2024',
                          style: TextStyle(
                              color:
                                  isLight ? Colors.black54 : Colors.white54))),
                  SizedBox(height: 20),
                  TechWidgetMsg(
                    isTech: true,
                    msg: S.of(context).LoremIpsumShortLong,
                  ),
                  TechWidgetMsg(
                    isTech: false,
                    msg: S.of(context).LoremIpsumShortLong,
                  ),
                  TechWidgetMsg(
                    isTech: false,
                    msg: S.of(context).LoremIpsumShortLong,
                  ),
                  TechWidgetMsg(
                    isTech: true,
                    msg: S.of(context).LoremIpsumShortLong,
                  ),
                ],
              )),
              SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          color: ThemeControllerProvider.of(
                                      App.scaffoldMessengerKey.currentContext!)
                                  .isLight
                              ? Colors.grey.withValues(alpha: 0.15)
                              : Colors.white12,
                          border: Border.all(
                              color: isLight
                                  ? Colors.grey.withValues(alpha: 0.5)
                                  : Colors.white24)),
                      child: TextField(
                        cursorColor: isLight ? Colors.black : Colors.white,
                        style: AppFontStyle(fontSize: 14).getFontStyle(),
                        decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: S.of(context).TypeYourMessageHere,
                            hintStyle: AppFontStyle(
                                    color: isLight
                                        ? Colors.grey.withValues(alpha: 0.69)
                                        : Colors.white54,
                                    fontSize: 12)
                                .getFontStyle()),
                      ),
                    ),
                  ),
                  SizedBox(width: 15),
                  CircleAvatar(
                    radius: 25,
                    backgroundColor: AppColors.primary,
                    child: Image.asset(
                      ImgAsset.sendIcon,
                      width: 25,
                    ),
                  )
                ],
              )
            ],
          ),
        ));
  }
}
