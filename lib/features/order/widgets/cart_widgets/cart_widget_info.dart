import 'package:flutter/material.dart';

import '../../../../configs/app_colors.dart';
import '../../../../configs/app_font_style.dart';
import '../../../../core/general_widgets/g_widget_button.dart';
import '../../../../core/general_widgets/g_widget_txt_field.dart';
import '../../../../generated/l10n.dart';

class CartWidgetInfo extends StatelessWidget {
  const CartWidgetInfo({super.key, required this.onNext});
  final Function() onNext;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 15),
        Text(S.of(context).DeliveryInformation,
            style: AppFontStyle(fontSize: 14, fontWeight: FontWeight.w500)
                .getFontStyle()),
        SizedBox(height: 10),
        GWidgetTxtField(
          hintTxt: S.of(context).DetailedAddress,
          textInputType: TextInputType.multiline,
          maxLines: null,
          height: 120,
        ),
        SizedBox(height: 10),
        GWidgetTxtField(
          hintTxt: S.of(context).Notes,
          textInputType: TextInputType.multiline,
          maxLines: null,
          height: 120,
        ),
        SizedBox(height: 10),
        GWidgetTxtField(hintTxt: S.of(context).ContactNumber),
        SizedBox(height: 28),
        GWidgetButton(
          backgroundColor: AppColors.primary,
          width: double.infinity,
          onPressed: onNext,
          text: S.of(context).Next,
          padding: 0,
        ),
        SizedBox(height: 10),
      ],
    );
  }
}
