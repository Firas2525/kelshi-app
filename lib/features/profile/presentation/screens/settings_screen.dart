import 'package:flutter/material.dart';
import '../../../../core/general_widgets/g_widget_app_bar.dart';
import '../../../../generated/l10n.dart';
import '../widgets/bodies/settings_body.dart';
import '../widgets/settings_widgets/settings_widget_color_system.dart';
import '../widgets/settings_widgets/settings_widget_lang_body.dart';

class SettingsScr extends StatefulWidget {
  const SettingsScr({super.key});
  static const route = '/SettingsScr';

  @override
  State<SettingsScr> createState() => _SettingsScrState();
}

class _SettingsScrState extends State<SettingsScr> {
  bool isLang = false;
  bool colorSystem = false;

  @override
  Widget build(BuildContext context) {
    return GWidgetAppBar(
        title: isLang
            ? S.of(context).Languages
            : colorSystem
                ? S.of(context).colorsystem
                : S.of(context).settings,
        onBack: () {
          if (isLang) {
            setState(() {
              isLang = false;
            });
            return false;
          }
          if (colorSystem) {
            setState(() {
              colorSystem = false;
            });
            return false;
          }
          Navigator.pop(context);
        },
        // ignore: deprecated_member_use
        widget: WillPopScope(
          onWillPop: () async {
            if (isLang) {
              setState(() {
                isLang = false;
              });
              return false;
            }
            if (colorSystem) {
              setState(() {
                colorSystem = false;
              });
              return false;
            }
            Navigator.pop(context);
            return false;
          },
          child: Padding(
              padding: EdgeInsets.all(20),
              child: isLang
                  ? SettingsWidgetLangBody()
                  : colorSystem
                      ? SettingsWidgetColorSystem()
                      : SettingsBody(onLangNavi: () {
                          setState(() {
                            isLang = true;
                          });
                        }, onColorSystemNavi: () {
                          setState(() {
                            colorSystem = true;
                          });
                        })),
        ));
  }
}
