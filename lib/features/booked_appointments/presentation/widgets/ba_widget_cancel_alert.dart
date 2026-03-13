import 'package:flutter/material.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/configs/app_font_style.dart';
import 'package:super_app/core/general_widgets/g_widget_button.dart';

import '../../../../generated/l10n.dart';

Future<bool> confirmDeleteAppointment(BuildContext context) async {
  final result = await showDialog<bool>(
    context: context,
    barrierDismissible: true, // tapping outside = cancel
    builder: (ctx) => AlertDialog(
      title: Text(S.of(context).cancel_appointment,
          style: AppFontStyle(fontSize: 20).getFontStyle()),
      content: Text(S.of(context).this_action_cannot_be_undone,
          style: AppFontStyle(fontSize: 14).getFontStyle()),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(false),
          child:
              Text(S.of(context).close, style: AppFontStyle().getFontStyle()),
        ),
        GWidgetButton(
            heigth: 35,
            backgroundColor: AppColors.redColor,
            text: S.of(context).Cancel,
            colorText: Colors.white,
            onPressed: () => Navigator.of(ctx).pop(true)),
      ],
    ),
  );

  return result ?? false;
}
