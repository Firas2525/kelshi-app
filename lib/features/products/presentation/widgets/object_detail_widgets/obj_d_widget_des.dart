import 'package:flutter/material.dart';
import 'package:super_app/configs/app_colors.dart';

import '../../../../../configs/app_font_style.dart';
import '../../../../../generated/l10n.dart';

class ObjDWidgetDes extends StatelessWidget {
  const ObjDWidgetDes({super.key, required this.description});
  final String description;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 10),
        Text(S.of(context).Description,
            style: AppFontStyle(fontSize: 15, fontWeight: FontWeight.bold)
                .getFontStyle()),
        SizedBox(height: 5),
        Text(description.replaceAll('&nbsp', ' ').replaceAll(';', ''),
            textAlign: TextAlign.start,
            style: AppFontStyle(
                    color: isLight ? Colors.black54 : Colors.white30,
                    fontSize: 14,
                    fontWeight: FontWeight.w400)
                .getFontStyle()),
        SizedBox(height: 10),
      ],
    );
  }
}
