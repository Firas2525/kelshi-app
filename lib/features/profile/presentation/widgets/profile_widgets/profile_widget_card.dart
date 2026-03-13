import 'package:flutter/material.dart';

import '../../../../../configs/app_colors.dart';
import '../../../../../configs/app_font_style.dart';

class ProfileWidgetCard extends StatelessWidget {
  const ProfileWidgetCard(
      {super.key,
      required this.text,
      required this.imgPath,
      required this.onNavi});
  final String text;
  final String imgPath;
  final Function() onNavi;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return InkWell(
      onTap: onNavi,
      child: Container(
        margin: EdgeInsets.only(bottom: 15),
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: isLight ? Colors.white : Colors.white12,
            border: Border.all(
              color: Colors.white30,
            )),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 29,
                  backgroundColor: isLight
                      ? Colors.grey.withValues(alpha: 0.2)
                      : Colors.white30,
                  child: CircleAvatar(
                    radius: 28,
                    backgroundColor: isLight
                        ? Colors.white
                        : Colors.black.withValues(alpha: 0.25),
                    child: Image.asset(
                      imgPath,
                      width: 30,
                      color: isLight ? AppColors.primary : Colors.white,
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Text(text, style: AppFontStyle(fontSize: 15).getFontStyle())
              ],
            ),
            Icon(
              Icons.arrow_forward_outlined,
              color: isLight ? Colors.black : Colors.white,
            )
          ],
        ),
      ),
    );
  }
}
