import 'package:flutter/material.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/core/general_widgets/g_widget_button.dart';
import 'package:super_app/core/general_widgets/g_widget_txt_field.dart';

import '../../../../generated/l10n.dart';
import '../widgets/user_widget_auth.dart';

class NewPassScr extends StatelessWidget {
  const NewPassScr({super.key});
  static const route = '/NewPassScr';

  @override
  Widget build(BuildContext context) {
    return UserWidgetAuth(
        title: S.of(context).EnterNewPassword,
        body: Column(
          children: [
            GWidgetTxtField(
                hintTxt: S.of(context).PasswordStar, isPassword: true),
            SizedBox(height: 16),
            GWidgetTxtField(
                hintTxt: S.of(context).ConfirmPasswordStar, isPassword: true),
            SizedBox(height: 30),
            GWidgetButton(
              backgroundColor: AppColors.primary,
              width: double.infinity,
              colorText: Colors.white,
              fontSize: 19,
              text: S.of(context).Confirm,
              onPressed: () => null,
            )
          ],
        ));
  }
}
