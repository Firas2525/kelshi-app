import 'package:flutter/material.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/configs/app_font_style.dart';
import 'package:super_app/core/general_widgets/g_widget_divider.dart';

import '../../../../core/general_widgets/g_widget_button.dart';
import '../../../../generated/l10n.dart';

class CartWidgetSummary extends StatelessWidget {
  const CartWidgetSummary({super.key, required this.isOrderDetail});
  final bool isOrderDetail;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 15),
        CartWidgetSumTxtValue(
            text: S.of(context).PriceBeforeTaxes, price: '20'),
        CartWidgetSumTxtValue(text: S.of(context).Taxes, price: '20'),
        CartWidgetSumTxtValue(text: S.of(context).DeliveryCost, price: '20'),
        CartWidgetSumTxtValue(
          text: S.of(context).TotalPrice,
          price: '60',
          fontSize: 16,
          colorText: isLight ? Colors.black : Colors.white,
        ),
        GWidgetDivider(),
        SizedBox(height: 20),
        CartWidgetSumParg(
          title: S.of(context).DetailedAddress,
          paragraph: S.of(context).LoremIpsumShort,
        ),
        CartWidgetSumParg(
          title: S.of(context).Notes,
          paragraph: S.of(context).LoremIpsumShort,
        ),
        CartWidgetSumParg(
            title: S.of(context).ContactNumber, paragraph: '+963 99 219 365 4'),
        SizedBox(height: 28),
        if (!isOrderDetail)
          GWidgetButton(
            backgroundColor: AppColors.primary,
            width: double.infinity,
            onPressed: () {},
            text: S.of(context).OrderNow,
            padding: 0,
          ),
        if (!isOrderDetail) SizedBox(height: 10),
      ],
    );
  }
}

class CartWidgetSumParg extends StatelessWidget {
  const CartWidgetSumParg(
      {super.key, required this.title, required this.paragraph});
  final String title;
  final String paragraph;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: AppFontStyle(
                    color: isLight ? Colors.black38 : Colors.white54,
                    fontSize: 12.5)
                .getFontStyle()),
        SizedBox(height: 2),
        Text(paragraph, style: AppFontStyle(fontSize: 14).getFontStyle()),
        SizedBox(height: 14)
      ],
    );
  }
}

class CartWidgetSumTxtValue extends StatelessWidget {
  const CartWidgetSumTxtValue(
      {super.key,
      required this.text,
      required this.price,
      this.fontSize,
      this.colorText});
  final String text;
  final String price;
  final double? fontSize;
  final Color? colorText;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return Padding(
      padding: EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(text,
              style: AppFontStyle(
                      color: colorText ??
                          (isLight ? Colors.black54 : Colors.white54),
                      fontSize: fontSize ?? 14)
                  .getFontStyle()),
          Text('\$$price',
              style: AppFontStyle(
                      color: AppColors.primary, fontSize: fontSize ?? 14)
                  .getFontStyle())
        ],
      ),
    );
  }
}
