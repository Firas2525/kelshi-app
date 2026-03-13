import 'package:flutter/material.dart';

import '../../../../app.dart';
import '../../../../configs/app_colors.dart';
import '../../../../configs/app_font_style.dart';
import '../../../../core/general_widgets/g_widget_divider.dart';
import '../../../../core/utils/assets_manager.dart';
import '../../../../generated/l10n.dart';

class FiltWidgetCateg extends StatelessWidget {
  const FiltWidgetCateg(
      {super.key, required this.onPress, required this.categPicked});
  final Function(int index) onPress;
  final int categPicked;

  @override
  Widget build(BuildContext context) {
    List<Map> categories = [
      {'text': S.of(context).Properties, 'image': ImgAsset.propertiesIcon},
      {'text': S.of(context).Pharmacies, 'image': ImgAsset.pharmaciesIcon},
      {'text': S.of(context).Clinics, 'image': ImgAsset.clinicsIcon},
      {'text': S.of(context).Salons, 'image': ImgAsset.salonsIcon}
    ];
    return Column(
      children: [
        GWidgetDivider(),
        Padding(
          padding: EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(S.of(context).SelectCategory,
                  style:
                      AppFontStyle(fontSize: 16.8, fontWeight: FontWeight.w400)
                          .getFontStyle()),
              SizedBox(height: 10),
              Row(
                children: [
                  CategWidget(
                    text: categories[0]['text'],
                    imgPath: categories[0]['image'],
                    onPress: () => onPress(0),
                    isPicked: categPicked == 0,
                  ),
                  SizedBox(width: 10),
                  CategWidget(
                    text: categories[1]['text'],
                    imgPath: categories[1]['image'],
                    onPress: () => onPress(1),
                    isPicked: categPicked == 1,
                    isDisable: true,
                  ),
                  SizedBox(width: 10),
                  CategWidget(
                    text: categories[2]['text'],
                    imgPath: categories[2]['image'],
                    onPress: () => onPress(2),
                    isPicked: categPicked == 2,
                    isDisable: true,
                  ),
                  SizedBox(width: 10),
                  CategWidget(
                    text: categories[3]['text'],
                    imgPath: categories[3]['image'],
                    onPress: () => onPress(3),
                    isPicked: categPicked == 3,
                    isDisable: true,
                  )
                ],
              )
            ],
          ),
        )
      ],
    );
  }
}

class CategWidget extends StatelessWidget {
  const CategWidget(
      {super.key,
      required this.text,
      required this.imgPath,
      required this.onPress,
      required this.isPicked,
      this.isDisable = false});
  final String text;
  final String imgPath;
  final Function() onPress;
  final bool isPicked;
  final bool isDisable;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return Expanded(
      child: InkWell(
        onTap: onPress,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
              border: isPicked
                  ? null
                  : Border.all(
                      color: isLight
                          ? Colors.grey.withValues(alpha: 0.2)
                          : Colors.white.withValues(alpha: 0.2)),
              borderRadius: BorderRadius.circular(5),
              color: isPicked
                  ? AppColors.primary
                  : isLight
                      ? Colors.grey.withValues(alpha: 0.15)
                      : Colors.white.withValues(alpha: 0.15)),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Opacity(
                  opacity: isDisable ? 0.28 : 1,
                  child: Column(
                    children: [
                      Image.asset(
                        imgPath,
                        width: 29,
                        height: 29,
                        color: ThemeControllerProvider.of(App
                                        .scaffoldMessengerKey.currentContext!)
                                    .isLight &&
                                !isPicked
                            ? Colors.grey
                            : null,
                      ),
                      SizedBox(height: 4),
                      Text(text,
                          style: AppFontStyle(
                                  color: isLight && !isPicked
                                      ? Colors.grey
                                      : Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w400)
                              .getFontStyle())
                    ],
                  )),
              if (isDisable)
                Container(
                  decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.68),
                      borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(15))),
                ),
              if (isDisable)
                Text(S.of(context).CommingSoon,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.primary))
            ],
          ),
        ),
      ),
    );
  }
}

/*

*/
