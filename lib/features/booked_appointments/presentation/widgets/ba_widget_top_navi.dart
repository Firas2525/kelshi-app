import 'package:flutter/material.dart';

import '../../../../app.dart';
import '../../../../configs/app_colors.dart';
import '../../../../configs/app_font_style.dart';
import '../../../../core/general_widgets/g_widget_services_pick.dart';
import '../../../../core/utils/assets_manager.dart';
import '../../../../generated/l10n.dart';

class BaWidgetTopNavi extends StatefulWidget {
  const BaWidgetTopNavi(
      {super.key,
      required this.indexPicked,
      required this.onPick,
      required this.onSelect,
      required this.indexSelected});

  final int indexPicked;
  final int indexSelected;
  final Function(int index) onPick;
  final Function(int index) onSelect;

  @override
  State<BaWidgetTopNavi> createState() => _BaWidgetTopNaviState();
}

class _BaWidgetTopNaviState extends State<BaWidgetTopNavi> {
  List<Map> texts(context) => [
       /* {
          'text': S.of(context).Salons,
          'icon': ImgAsset.salonsIcon,
          'background': ImgAsset.salonsBackground
        },*/
        {
          'text': S.of(context).transport,
          'icon': ImgAsset.transportIcon,
          'background': ImgAsset.transportBackground
        },/*
        {
          'text': S.of(App.scaffoldMessengerKey.currentContext!).healthcare,
          'icon': ImgAsset.pharmaciesIcon,
          'background': ImgAsset.pharmaciesBackground
        },
        {
          'text': S.of(App.scaffoldMessengerKey.currentContext!).home_services,
          'icon': ImgAsset.homeServiceIcon,
          'background': ImgAsset.homeServicesBackground
        },*/
      ];

  @override
  Widget build(BuildContext context) {
    final List<String> naviTexts = [
      S.of(context).InProgress,
      S.of(context).Completed,
      S.of(context).declined,
    ];
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return Column(
      children: [
        GWidgetServicesPick(
            texts: texts(context),
            onPress: (index) {
              widget.onSelect(index);
            },
            chosenIndex: widget.indexSelected),
        SizedBox(height: 25),
        widget.indexSelected != 1
            ? Row(
                children: List.generate(
                  naviTexts.length,
                  (index) => Expanded(
                    child: InkWell(
                      onTap: () => widget.onPick(index),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(naviTexts[index],
                              style: AppFontStyle(
                                      color: widget.indexPicked == index
                                          ? AppColors.primary
                                          : isLight
                                              ? Colors.black
                                              : Colors.white,
                                      fontSize: 15)
                                  .getFontStyle()),
                          SizedBox(height: 10),
                          Container(
                            height: 3,
                            margin: EdgeInsets.symmetric(horizontal: 15),
                            decoration: BoxDecoration(
                              color: index == widget.indexPicked
                                  ? AppColors.primary
                                  : Colors.transparent,
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(4),
                                topRight: Radius.circular(4),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              )
            : Container()
      ],
    );
  }
}
