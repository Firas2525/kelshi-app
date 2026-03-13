import 'package:flutter/material.dart';
import 'package:super_app/core/utils/assets_manager.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../configs/app_font_style.dart';
import '../../../../../generated/l10n.dart';

class LogsWidgetTop extends StatelessWidget {
  const LogsWidgetTop(
      {super.key, required this.onPress, required this.indexPicked});
  final Function(int index) onPress;
  final int indexPicked;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        LogsWidgetNavi(
            isPicked: indexPicked == 0,
            text: S.of(context).Pharmacies,
            imgPath: ImgAsset.pharmaciesIcon,
            onPress: () {
              onPress(0);
            }),
        LogsWidgetNavi(
            isPicked: indexPicked == 1,
            text: S.of(context).Clinics,
            imgPath: ImgAsset.clinicsIcon,
            onPress: () {
              onPress(1);
            }),
        LogsWidgetNavi(
            isPicked: indexPicked == 2,
            imgPath: ImgAsset.salonsIcon,
            text: S.of(context).Salons,
            onPress: () {
              onPress(2);
            })
      ],
    );
  }
}

class LogsWidgetNavi extends StatelessWidget {
  const LogsWidgetNavi(
      {super.key,
      required this.isPicked,
      required this.text,
      required this.onPress,
      required this.imgPath});
  final bool isPicked;
  final String text;
  final String imgPath;
  final Function() onPress;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return InkWell(
      onTap: onPress,
      child: Container(
        margin: EdgeInsets.all(5),
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 14),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(40),
            border: Border.all(
                color: isPicked
                    ? AppColors.primary.withValues(alpha: 0.2)
                    : isLight
                        ? Colors.grey.withValues(alpha: 0.2)
                        : Colors.white.withValues(alpha: 0.2)),
            color: isPicked
                ? AppColors.primary.withValues(alpha: 0.25)
                : isLight
                    ? Colors.grey.withValues(alpha: 0.1)
                    : Colors.white.withValues(alpha: 0.25)),
        child: Row(
          children: [
            Image.asset(
              imgPath,
              color: isPicked ? AppColors.primary : Colors.black54,
              width: 14,
            ),
            SizedBox(width: 5),
            Text(text,
                style: AppFontStyle(
                  fontSize: 11,
                  color: isPicked ? AppColors.primary : Colors.black54,
                  fontWeight: FontWeight.w500,
                ).getFontStyle())
          ],
        ),
      ),
    );
  }
}
