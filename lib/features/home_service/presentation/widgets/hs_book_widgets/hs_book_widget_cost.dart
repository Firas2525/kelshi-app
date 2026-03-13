import 'package:flutter/material.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../configs/app_font_style.dart';
import '../../../../../core/general_functions/g_fun_convert.dart';
import '../../../../../core/general_models/home_service_model/g_model_service.dart';
import '../../../../../generated/l10n.dart';

class HsBookWidgetCost extends StatelessWidget {
  const HsBookWidgetCost({super.key, required this.gModelService});
  final GModelService gModelService;

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: isLight ? Colors.white : Colors.white12,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).bookingDetails,
            style: AppFontStyle(fontSize: 18).getFontStyle(),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Opacity(
                opacity: 0.6,
                child: Text(
                  S.of(context).service_type,
                  style: AppFontStyle(fontSize: 16).getFontStyle(),
                ),
              ),
              Text(
                gModelService.name ?? '',
                style: AppFontStyle(fontSize: 16, color: AppColors.primary)
                    .getFontStyle(),
              ),
            ],
          ),
          SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Opacity(
                opacity: 0.6,
                child: Text(
                  GFunConvert.convertPriceType(gModelService.priceType),
                  style: AppFontStyle(fontSize: 16).getFontStyle(),
                ),
              ),
              Text(
                gModelService.price ?? '',
                style: AppFontStyle(fontSize: 16, color: AppColors.primary)
                    .getFontStyle(),
              ),
            ],
          )
        ],
      ),
    );
  }
}
