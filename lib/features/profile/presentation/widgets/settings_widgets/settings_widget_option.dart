import 'package:flutter/material.dart';

import '../../../../../configs/app_colors.dart';
import '../../../../../configs/app_font_style.dart';

class SettingsWidgetOption extends StatelessWidget {
  const SettingsWidgetOption(
      {super.key,
      required this.text,
      required this.isPicked,
      required this.onPick});
  final String text;
  final bool isPicked;
  final Function() onPick;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return InkWell(
      onTap: onPick,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 16, horizontal: 10),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: isLight ? Colors.white : Colors.white12,
            border: Border.all(
              width: 0.6,
              color: isLight ? AppColors.primary : Colors.white30,
            )),
        child: Row(
          children: [
            CircleAvatar(
              radius: 12,
              backgroundColor: isPicked ? AppColors.primary : Colors.grey,
              child: CircleAvatar(
                radius: 11,
                backgroundColor: isLight
                    ? Colors.white
                    : isPicked
                        ? null
                        : Colors.white12,
                child: isPicked
                    ? CircleAvatar(
                        radius: 6.5,
                        backgroundColor: AppColors.primary,
                      )
                    : null,
              ),
            ),
            SizedBox(width: 8),
            Text(text, style: AppFontStyle(fontSize: 16).getFontStyle()),
          ],
        ),
      ),
    );
  }
}
