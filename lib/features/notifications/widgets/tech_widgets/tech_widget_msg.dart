import 'package:flutter/material.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/configs/app_font_style.dart';
import 'package:super_app/core/utils/assets_manager.dart';

class TechWidgetMsg extends StatelessWidget {
  const TechWidgetMsg({super.key, required this.isTech, required this.msg});
  final bool isTech;
  final String msg;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return Padding(
      padding: EdgeInsets.only(bottom: 15),
      child: Row(
        mainAxisAlignment:
            isTech ? MainAxisAlignment.start : MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isTech)
            Padding(
              padding: EdgeInsets.only(right: 10),
              child: CircleAvatar(
                radius: 24,
                backgroundColor: isLight
                    ? Colors.grey.withValues(alpha: 0.3)
                    : Colors.white24,
                child: Image.asset(
                  ImgAsset.profileTechnial,
                  width: 25,
                  color: isLight ? Colors.black : null,
                ),
              ),
            ),
          Expanded(
            child: Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                  color: isTech
                      ? isLight
                          ? Colors.grey.withValues(alpha: 0.3)
                          : Colors.white24
                      : AppColors.primary,
                  borderRadius: BorderRadius.only(
                      topRight: isTech ? Radius.circular(12) : Radius.zero,
                      topLeft: isTech ? Radius.zero : Radius.circular(12),
                      bottomLeft: Radius.circular(12),
                      bottomRight: Radius.circular(12))),
              child: Text(
                msg,
                style: AppFontStyle(
                        color: isLight && isTech ? Colors.black : Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w400)
                    .getFontStyle(),
              ),
            ),
          )
        ],
      ),
    );
  }
}
