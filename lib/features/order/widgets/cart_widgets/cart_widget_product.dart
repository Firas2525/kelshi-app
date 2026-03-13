import 'package:flutter/material.dart';

import '../../../../app.dart';
import '../../../../configs/app_colors.dart';
import '../../../../configs/app_font_style.dart';
import '../../../../generated/l10n.dart';

class CartWidgetProduct extends StatelessWidget {
  const CartWidgetProduct({super.key, required this.isSummary});
  final bool isSummary;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return Container(
      height: 100,
      margin: EdgeInsets.only(bottom: 15),
      padding: EdgeInsets.only(left: 15, top: 10, bottom: 10, right: 6),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: isLight ? Colors.white : Colors.white.withValues(alpha: 0.2),
          border: Border.all(color: Colors.white38)),
      child: Row(
        children: [
          Container(
            height: 100,
            width: 80,
            decoration: BoxDecoration(
                color: isLight ? Colors.black12 : Colors.white,
                borderRadius: BorderRadius.circular(15)),
          ),
          SizedBox(width: 14),
          Expanded(
              child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(S.of(context).ProductNamed,
                  maxLines: 1,
                  overflow: TextOverflow.clip,
                  style: AppFontStyle(fontSize: 16, fontWeight: FontWeight.w500)
                      .getFontStyle()),
              Row(
                mainAxisAlignment: isSummary
                    ? MainAxisAlignment.spaceBetween
                    : MainAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(S.of(context).Individual,
                          maxLines: 1,
                          overflow: TextOverflow.clip,
                          style: AppFontStyle(
                                  color:
                                      isLight ? Colors.black54 : Colors.white54,
                                  fontSize: 11)
                              .getFontStyle()),
                      Text('\$20',
                          style: AppFontStyle(
                                  color: AppColors.primary, fontSize: 11)
                              .getFontStyle())
                    ],
                  ),
                  if (isSummary) SizedBox(width: 6),
                  if (isSummary)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(S.of(context).Quantity,
                            maxLines: 1,
                            overflow: TextOverflow.clip,
                            style: AppFontStyle(
                                    color: isLight
                                        ? Colors.black54
                                        : Colors.white54,
                                    fontSize: 11)
                                .getFontStyle()),
                        Text('x3',
                            style: AppFontStyle(
                                    color: AppColors.primary, fontSize: 11)
                                .getFontStyle())
                      ],
                    ),
                  SizedBox(width: 6),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(S.of(context).TotalPrice,
                          maxLines: 1,
                          overflow: TextOverflow.clip,
                          style: AppFontStyle(
                                  color:
                                      isLight ? Colors.black54 : Colors.white54,
                                  fontSize: 11)
                              .getFontStyle()),
                      Text('\$100',
                          style: AppFontStyle(
                                  color: AppColors.primary, fontSize: 11)
                              .getFontStyle())
                    ],
                  ),
                ],
              )
            ],
          )),
          if (!isSummary) SizedBox(width: 5),
          if (!isSummary)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 5),
              decoration: BoxDecoration(
                  color: ThemeControllerProvider.of(
                              App.scaffoldMessengerKey.currentContext!)
                          .isLight
                      ? Colors.black.withValues(alpha: 0.1)
                      : Colors.white.withValues(alpha: 0.25),
                  borderRadius: BorderRadius.circular(50)),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: isLight
                        ? Colors.black.withValues(alpha: 0.3)
                        : Colors.white.withValues(alpha: 0.5),
                    radius: 11,
                    child: Icon(
                      Icons.horizontal_rule,
                      color: Colors.white,
                      size: 14,
                    ),
                  ),
                  SizedBox(width: 8),
                  Text('5', style: AppFontStyle().getFontStyle()),
                  SizedBox(width: 8),
                  CircleAvatar(
                    backgroundColor: AppColors.primary,
                    radius: 11,
                    child: Icon(
                      Icons.add,
                      color: Colors.white,
                      size: 14,
                    ),
                  )
                ],
              ),
            )
        ],
      ),
    );
  }
}
