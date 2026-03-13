import 'package:flutter/material.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/configs/app_font_style.dart';
import 'package:super_app/core/general_widgets/g_widget_button.dart';
import 'package:super_app/core/general_widgets/g_widget_navi_bottom.dart';
import 'package:super_app/core/utils/assets_manager.dart';
import '../../../../generated/l10n.dart';
import '../widgets/user_widget_switch_lng.dart';
import 'login_scr.dart';
import 'sign_up_scr.dart';

class WelcomeScr extends StatefulWidget {
  const WelcomeScr({super.key});
  static const route = '/WelcomeScr';

  @override
  State<WelcomeScr> createState() => _WelcomeScrState();
}

class _WelcomeScrState extends State<WelcomeScr> {
  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Stack(
        children: [
          Container(
            margin: EdgeInsets.only(top: 20),
            padding: EdgeInsets.all(20),
            width: double.infinity,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(isLight ? ImgAsset.logo : ImgAsset.logoWhite,
                    fit: BoxFit.contain,
                    width: MediaQuery.of(context).size.width * 1 / 1.4),
                SizedBox(height: 10),
                Text(S.of(context).OneApp,
                    textAlign: TextAlign.center,
                    style: AppFontStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 28,
                            keepArabicFont: false)
                        .getFontStyle()),
                SizedBox(height: 28),
                GWidgetButton(
                  width: double.infinity,
                  backgroundColor: AppColors.primary,
                  colorText: Colors.white,
                  text: S.of(context).Login,
                  fontSize: 19,
                  onPressed: () async {
                    await Navigator.pushNamed(context, LoginScr.route);
                  },
                ),
                SizedBox(height: 18),
                GWidgetButton(
                  width: double.infinity,
                  backgroundColor: Colors.transparent,
                  border: Border.all(color: AppColors.primary),
                  colorText: AppColors.primary,
                  text: S.of(context).SignUp,
                  fontSize: 19,
                  onPressed: () async {
                    await Navigator.pushNamed(context, SignUpScr.route);
                  },
                ),
                SizedBox(height: 18),
                InkWell(
                  onTap: () async => await Navigator.pushNamed(
                      context, GWidgetNaviBottom.route),
                  child: Text(
                    S.of(context).Skip,
                    textAlign: TextAlign.center,
                    style: AppFontStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w700,
                      keepArabicFont: false,
                    ).getFontStyle(),
                  ),
                ),
                SizedBox(height: 15),
                UserWidgetSwitchLng()
              ],
            ),
          ),
          Padding(
              padding: EdgeInsets.only(top: 40, left: 10, right: 10),
              child: ThemeModeSwitch(
                center: true,
              ))
        ],
      ),
    );
  }
}
