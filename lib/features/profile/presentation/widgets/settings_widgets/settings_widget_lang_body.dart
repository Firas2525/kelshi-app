import 'package:flutter/material.dart';

import '../../../../../configs/app_locale.dart';
import '../../../../../core/general_widgets/g_widget_restart.dart';
import '../../../../user/presentation/screens/splash_scr.dart';
import 'settings_widget_alert.dart';
import 'settings_widget_option.dart';

class SettingsWidgetLangBody extends StatelessWidget {
  const SettingsWidgetLangBody({super.key, this.isRow = false});
  final bool isRow;

  @override
  Widget build(BuildContext context) {
    final localeController = LocaleControllerProvider.of(context);
    final langCode = localeController.locale.languageCode;
    return isRow
        ? Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: list(
                context: context,
                langCode: langCode,
                localeController: localeController,
                isRow: isRow),
          )
        : Column(
            children: list(
                context: context,
                langCode: langCode,
                localeController: localeController,
                isRow: isRow),
          );
  }
}

List<Widget> list(
        {required BuildContext context,
        required String langCode,
        required LocaleController localeController,
        required bool isRow}) =>
    isRow
        ? [
            Expanded(
              child: SettingsWidgetOption(
                isPicked: langCode == 'en',
                text: 'English',
                onPick: () async {
                  if (langCode != 'en') {
                    final bool isRestart =
                        await SettingsWidgetAlert.showRestartAlert(context);
                    if (isRestart) {
                      localeController.toggleLanguage();
                      RestartWidget.restartApp(context);
                      await Navigator.pushNamedAndRemoveUntil(
                          context, SplashScr.route, (route) => false);
                    }
                  }
                },
              ),
            ),
            SizedBox(width: 5),
            Expanded(
              child: SettingsWidgetOption(
                isPicked: langCode == 'ar',
                text: 'اللغة العربية',
                onPick: () async {
                  if (langCode != 'ar') {
                    final bool isRestart =
                        await SettingsWidgetAlert.showRestartAlert(context);
                    if (isRestart) {
                      localeController.toggleLanguage();
                      RestartWidget.restartApp(context);
                      await Navigator.pushNamedAndRemoveUntil(
                          context, SplashScr.route, (route) => false);
                    }
                  }
                },
              ),
            )
          ]
        : [
            SettingsWidgetOption(
              isPicked: langCode == 'en',
              text: 'English',
              onPick: () async {
                if (langCode != 'en') {
                  final bool isRestart =
                      await SettingsWidgetAlert.showRestartAlert(context);
                  if (isRestart) {
                    localeController.toggleLanguage();
                    RestartWidget.restartApp(context);
                    await Navigator.pushNamedAndRemoveUntil(
                        context, SplashScr.route, (route) => false);
                  }
                }
              },
            ),
            SizedBox(height: 20),
            SettingsWidgetOption(
              isPicked: langCode == 'ar',
              text: 'اللغة العربية',
              onPick: () async {
                if (langCode != 'ar') {
                  final bool isRestart =
                      await SettingsWidgetAlert.showRestartAlert(context);
                  if (isRestart) {
                    localeController.toggleLanguage();
                    RestartWidget.restartApp(context);
                    await Navigator.pushNamedAndRemoveUntil(
                        context, SplashScr.route, (route) => false);
                  }
                }
              },
            )
          ];
