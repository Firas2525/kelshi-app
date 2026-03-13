import 'package:flutter/material.dart';

import '../../../../configs/app_colors.dart';
import '../../../../configs/app_font_style.dart';
import '../../../../generated/l10n.dart';

class SaveWidgetEmpty extends StatelessWidget {
  const SaveWidgetEmpty({super.key});

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(height: MediaQuery.of(context).size.height * 1 / 116),
        Icon(Icons.hourglass_empty,
            color: isLight ? Colors.black54 : Colors.white60),
        SizedBox(height: 15),
        Text(S.of(context).NoSavedItemsYet,
            style:
                AppFontStyle(color: isLight ? Colors.black54 : Colors.white60)
                    .getFontStyle()),
      ],
    );
  }
}
