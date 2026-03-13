import 'package:flutter/material.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/core/general_widgets/g_widget_divider.dart';

import '../../../../configs/app_font_style.dart';

class FiltWidgetOptions extends StatelessWidget {
  const FiltWidgetOptions(
      {super.key,
      required this.title,
      required this.texts,
      this.pickedIndex,
      required this.onPress,
      this.padding,
      this.showDivider = true,
      this.pickedList});
  final String title;
  final List<String> texts;
  final int? pickedIndex;
  final List<int>? pickedList;
  final Function(int index) onPress;
  final double? padding;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showDivider) GWidgetDivider(),
        Padding(
          padding: EdgeInsets.all(padding ?? 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: AppFontStyle(
                          fontSize: 16.8,
                          fontWeight: FontWeight.w400,
                          color: isLight ? Colors.black : Colors.white)
                      .getFontStyle()),
              SizedBox(height: 15),
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.start,
                children: List.generate(
                    texts.length,
                    (index) => CardWidget(
                          isPicked: pickedList != null
                              ? pickedList!.contains(index)
                              : pickedIndex == index,
                          text: texts[index],
                          onPress: () {
                            onPress(index);
                          },
                        )),
              )
            ],
          ),
        )
      ],
    );
  }
}

class CardWidget extends StatelessWidget {
  const CardWidget(
      {super.key,
      required this.isPicked,
      required this.text,
      required this.onPress});
  final bool isPicked;
  final String text;
  final Function() onPress;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return InkWell(
      onTap: onPress,
      child: Container(
        margin: EdgeInsets.all(5),
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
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
                    ? Colors.grey.withValues(alpha: 0.15)
                    : Colors.white.withValues(alpha: 0.25)),
        child: Text(text,
            style: AppFontStyle(
              fontSize: 12.5,
              color: isPicked
                  ? AppColors.primary
                  : isLight
                      ? Colors.black87
                      : Colors.white,
              fontWeight: FontWeight.w500,
            ).getFontStyle()),
      ),
    );
  }
}
