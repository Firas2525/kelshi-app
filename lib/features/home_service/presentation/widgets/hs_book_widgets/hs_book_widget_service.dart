import 'dart:developer';

import 'package:flutter/material.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../configs/app_font_style.dart';
import '../../../../../core/general_models/home_service_model/g_model_service.dart';
import '../../../../../core/general_widgets/g_widget_text_more.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';

class HsBookWidgetService extends StatelessWidget {
  const HsBookWidgetService({super.key, required this.homeServiceModel});
  final GModelService homeServiceModel;

  @override
  Widget build(BuildContext context) {
    log('DES: ${homeServiceModel.aboutus?.name}');
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      width: double.infinity,
      // height: 120,
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: isLight ? Colors.white : Colors.white12,
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Opacity(
                  opacity: 0.68,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(homeServiceModel.name ?? '',
                          style: AppFontStyle(
                                  fontWeight: FontWeight.w500, fontSize: 16)
                              .getFontStyle()),
                      SizedBox(height: 4),
                      GWidgetTextMore(
                          text: (homeServiceModel.aboutus?.name)
                                  ?.replaceAll('<p>', '')
                                  .replaceAll('</p>', '')
                                  .replaceAll('&nbsp;', ' ') ??
                              '',
                          appFontStyle: AppFontStyle(fontSize: 12))
                    ],
                  ),
                ),
              ),
              SizedBox(width: 15),
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    image: homeServiceModel.image == null
                        ? DecorationImage(
                            fit: BoxFit.cover,
                            image: AssetImage(ImgAsset.serviceDefaultImage))
                        : DecorationImage(
                            fit: BoxFit.cover,
                            image: NetworkImage(homeServiceModel.image!))),
                child: homeServiceModel.image == null
                    ? Text(S.of(context).no_image,
                        style: AppFontStyle().getFontStyle())
                    : null,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
