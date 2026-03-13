import 'package:flutter/material.dart';
import 'package:super_app/core/utils/assets_manager.dart';

import '../../../../../configs/app_colors.dart';
import '../../../../../configs/app_font_style.dart';

class HsBookWidgetCompany extends StatelessWidget {
  const HsBookWidgetCompany({super.key});

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;

    return Container(
        margin: EdgeInsets.only(top: 15),
        decoration: BoxDecoration(
          color: isLight ? Colors.white : Colors.white12,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: (isLight ? Colors.white : Colors.white12)
                .withValues(alpha: 0.25),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundImage: AssetImage(ImgAsset.clinicImage),
            ),
            SizedBox(width: 8),
            Expanded(
                child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text('Name',
                    style:
                        AppFontStyle(fontWeight: FontWeight.w900, fontSize: 15)
                            .getFontStyle()),
                SizedBox(height: 4),
                Text('DESCRIPTION',
                    style: AppFontStyle(
                            fontWeight: FontWeight.w400,
                            color: Colors.grey[200],
                            fontSize: 12)
                        .getFontStyle()),
                // Text('Member since',
                //     style: AppFontStyle(
                //             fontWeight: FontWeight.w400,
                //             color: Colors.grey[200],
                //             fontSize: 12)
                //         .getFontStyle()),
              ],
            ))
          ],
        ));
  }
}
