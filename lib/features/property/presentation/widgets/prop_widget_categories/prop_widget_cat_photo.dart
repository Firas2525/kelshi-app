import 'package:flutter/material.dart';

import '../../../../../configs/app_colors.dart';
import '../../../../../core/utils/assets_manager.dart';

class PropWidgetCatPhoto extends StatelessWidget {
  const PropWidgetCatPhoto({super.key, this.itemImage});
  final String? itemImage;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      width: 192,
      height: 137,
      decoration: BoxDecoration(
        image: itemImage == null
            ? DecorationImage(
                image: AssetImage(ImgAsset.apiPropProduct), fit: BoxFit.cover)
            : DecorationImage(
                image:
                 NetworkImage(itemImage!), fit: BoxFit.cover),
        color: isLight ? Colors.black : Colors.white54,
        borderRadius: BorderRadius.circular(5),
      ),
    );
  }
}
