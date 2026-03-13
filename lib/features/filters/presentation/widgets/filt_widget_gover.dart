import 'package:flutter/material.dart';
import 'package:super_app/app.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/core/general_widgets/g_widget_divider.dart';

import '../../../../configs/app_font_style.dart';
import '../../../../generated/l10n.dart';

class FiltWidgetGover extends StatelessWidget {
  const FiltWidgetGover(
      {super.key, required this.onPicked, required this.pickedIndex});
  final Function(int index) onPicked;
  final int? pickedIndex;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GWidgetDivider(),
        Padding(
          padding: EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(S.of(context).SelectTheGovernorate,
                  style:
                      AppFontStyle(fontSize: 16.8, fontWeight: FontWeight.w400)
                          .getFontStyle()),
              SizedBox(height: 15),
              Wrap(
                spacing: 8.0,
                runSpacing: 8.0,
                children: List.generate(
                    App.cities.length,
                    (index) => CheckWidget(
                          text: App.cities[index].name ?? '',
                          isPicked: index == pickedIndex,
                          onPressed: () {
                            onPicked(index);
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

class CheckWidget extends StatelessWidget {
  const CheckWidget(
      {super.key,
      required this.text,
      required this.onPressed,
      required this.isPicked});
  final Function() onPressed;
  final String text;
  final bool isPicked;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return Padding(
      padding: EdgeInsets.only(bottom: 5),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            onTap: onPressed,
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                  color: isPicked ? AppColors.primary : null,
                  borderRadius: BorderRadius.circular(5),
                  border: isPicked
                      ? null
                      : Border.all(
                          color: isLight ? Colors.grey : Colors.white,
                          width: 1)),
              child: isPicked
                  ? Icon(Icons.check, color: Colors.white, size: 15)
                  : null,
            ),
          ),
          SizedBox(width: 5),
          Text(text,
              style: AppFontStyle(
                      color: isLight ? Colors.grey : Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w400)
                  .getFontStyle()),
          SizedBox(width: 15),
        ],
      ),
    );
  }
}
