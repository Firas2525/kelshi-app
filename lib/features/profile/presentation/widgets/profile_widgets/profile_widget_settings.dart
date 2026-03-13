import 'package:flutter/material.dart';

import '../../../../../configs/app_colors.dart';
import '../../../../../configs/app_font_style.dart';
import '../../../../../core/general_widgets/g_widget_drop_cur.dart';
import '../../../../../generated/l10n.dart';
import '../settings_widgets/settings_widget_color_system.dart';
import '../settings_widgets/settings_widget_lang_body.dart';

class ProfileWidgetSettings extends StatelessWidget {
  const ProfileWidgetSettings({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _TitleWidget(
            title: S.of(context).Languages,
            child: SettingsWidgetLangBody(
              isRow: true,
            )),
        SizedBox(height: 10),
        _TitleWidget(
            title: S.of(context).select_currency, child: GWidgetDropCur()),
        SizedBox(height: 10),
        _TitleWidget(
            title: S.of(context).colorsystem,
            child: SettingsWidgetColorSystem(isRow: true)),
      ],
    );
  }
}

class _TitleWidget extends StatelessWidget {
  const _TitleWidget({required this.title, required this.child});
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: isLight ? Colors.white : Colors.white12,
          border: Border.all(
            color: Colors.white30,
          )),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppFontStyle(fontSize: 15).getFontStyle()),
          SizedBox(height: 10),
          child
        ],
      ),
    );
  }
}
