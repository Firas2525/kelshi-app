import 'package:flutter/material.dart';
import 'package:super_app/core/utils/assets_manager.dart';

import '../../../../configs/app_font_style.dart';
import '../../../../generated/l10n.dart';

class CartWidgetEmpty extends StatelessWidget {
  const CartWidgetEmpty({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        height: MediaQuery.of(context).size.height,
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(ImgAsset.cartEmpty, width: 280),
            SizedBox(height: 15),
            Text(
              S.of(context).YourCartIsEmpty,
              style: AppFontStyle(
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ).getFontStyle(),
            ),
          ],
        ),
      ),
    );
  }
}
