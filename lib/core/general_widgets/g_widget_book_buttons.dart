import 'package:flutter/material.dart';

import '../../configs/app_colors.dart';
import '../../generated/l10n.dart';
import '../utils/assets_manager.dart';
import 'g_widget_button.dart';

class GWidgetBookButtons extends StatelessWidget {
  const GWidgetBookButtons(
      {super.key,
      required this.onBook,
      required this.onPhone,
      required this.onWhatsApp,
      this.height});
  final Function() onBook;
  final Function() onPhone;
  final Function() onWhatsApp;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Row(
        children: [
          Expanded(
            child: GWidgetButton(
                backgroundColor: AppColors.primary,
                text: S.of(context).BookNow,
                width: 100,
                padding: 0,
                raduis: 20,
                fontSize: 12,
                heigth: height ?? 30,
                onPressed: onBook),
          ),
          SizedBox(width: 8),
          Expanded(
            child: GWidgetButton(
                backgroundColor: Colors.transparent,
                border: Border.all(color: AppColors.primary, width: 1),
                text: S.of(context).phoneNumber,
                colorText: AppColors.primary,
                width: 100,
                padding: 0,
                raduis: 20,
                fontSize: 11,
                widget: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5),
                  child: Icon(Icons.phone, color: AppColors.primary, size: 15),
                ),
                heigth: height ?? 35,
                onPressed: onPhone),
          ),
          SizedBox(width: 8),
          GestureDetector(
            onTap: onWhatsApp,
            child: CircleAvatar(
              radius: height == null ? 20 : (height! - 15),
              backgroundColor: AppColors.greenColor,
              child: Image(
                  image: AssetImage(
                    ImgAsset.whatsIcon,
                  ),
                  width: height == null ? 25 : height! - 10),
            ),
          ),
        ],
      ),
    );
  }
}
