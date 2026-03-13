import 'package:flutter/material.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/configs/app_font_style.dart';
import 'package:super_app/core/utils/assets_manager.dart';

import '../../../../generated/l10n.dart';

class ProductCardWidget extends StatelessWidget {
  const ProductCardWidget({super.key, required this.onPress});
  final Function() onPress;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return InkWell(
      onTap: onPress,
      child: Container(
        height: 179,
        width: 140,
        margin: EdgeInsets.only(right: 10),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: isLight ? Colors.white : Colors.white12,
            border: Border.all(color: Colors.white30)),
        child: Column(
          children: [
            Container(
              height: 100,
              decoration: BoxDecoration(
                image: DecorationImage(
                    image: AssetImage(ImgAsset.apiPropProduct),
                    fit: BoxFit.cover),
                borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(5),
              child: Column(
                children: [
                  Text(
                    S.of(context).HeadAndShouldersShampo,
                    maxLines: 2,
                    overflow: TextOverflow.clip,
                    style: AppFontStyle(fontSize: 11).getFontStyle(),
                  ),
                  SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '\$10',
                        style:
                            AppFontStyle(color: AppColors.primary, fontSize: 11)
                                .getFontStyle(),
                      ),
                      CircleAvatar(
                        radius: 14,
                        backgroundColor: AppColors.primary,
                        child: Icon(Icons.add, color: Colors.white, size: 15),
                      )
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
