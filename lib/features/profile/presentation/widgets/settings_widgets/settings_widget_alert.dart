import 'package:flutter/material.dart';

import '../../../../../configs/app_colors.dart';
import '../../../../../configs/app_font_style.dart';
import '../../../../../core/general_widgets/g_widget_button.dart';
import '../../../../../generated/l10n.dart';

class SettingsWidgetAlert {
  static Future<bool> showRestartAlert(BuildContext context) async {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false, // ما يقفلش بالضغط خارج الـ Alert
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: isLight ? Colors.white : Color(0XFF1A1B20),
          surfaceTintColor: isLight ? Colors.white : Color(0XFF1A1B20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(S.of(context).changeLang,
              style: AppFontStyle(fontSize: 20).getFontStyle()),
          content: Text(
            S.of(context).changeLangAlert,
            style: AppFontStyle(
                    fontSize: 14,
                    color: isLight ? Colors.black54 : Colors.white60)
                .getFontStyle(),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(S.of(context).Cancel,
                  style: AppFontStyle(fontSize: 15).getFontStyle()),
            ),
            GWidgetButton(
                backgroundColor: AppColors.primary,
                colorText: Colors.white,
                text: S.of(context).ok,
                padding: 0,
                width: 90,
                onPressed: () => Navigator.of(ctx).pop(true)),
          ],
        );
      },
    );

    return result ?? false; // default false لو المستخدم ما اختارش حاجة
  }
}
