import 'package:flutter/material.dart';
import 'package:super_app/configs/app_colors.dart';

import '../../../../app.dart';
import '../../../../configs/app_font_style.dart';
import '../../../../core/utils/assets_manager.dart';
import '../../../../generated/l10n.dart';

class NotiWidgetCard extends StatelessWidget {
  const NotiWidgetCard({super.key});

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
          border: Border(
              bottom: BorderSide(
                  color: isLight ? Colors.black26 : Colors.white24))),
      child: Row(
        children: [
          CircleAvatar(
            radius: 31,
            backgroundColor: isLight ? Colors.black54 : Colors.white54,
            child: CircleAvatar(
              radius: 30.5,
              backgroundColor:
                  isLight ? Colors.white : Colors.black.withValues(alpha: 0.55),
              child: Image.asset(
                ImgAsset.notificationIcon,
                color: isLight ? AppColors.primary : null,
                width: 34,
              ),
            ),
          ),
          SizedBox(width: 12),
          Expanded(
              child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(S.of(context).NoticeTitle,
                        style: AppFontStyle(
                                fontSize: 14, fontWeight: FontWeight.w500)
                            .getFontStyle()),
                  ),
                  Text('23/7/2025',
                      style: AppFontStyle(
                              color: ThemeControllerProvider.of(App
                                          .scaffoldMessengerKey.currentContext!)
                                      .isLight
                                  ? Colors.black38
                                  : Colors.white38,
                              fontSize: 12)
                          .getFontStyle()),
                ],
              ),
              SizedBox(height: 4),
              Text(S.of(context).LoremIpsumShort,
                  style: AppFontStyle(
                          color: isLight ? Colors.black38 : Colors.white38,
                          fontSize: 12)
                      .getFontStyle()),
            ],
          ))
        ],
      ),
    );
  }
}
