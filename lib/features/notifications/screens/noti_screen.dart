import 'package:flutter/material.dart';
import 'package:super_app/configs/app_colors.dart';

import '../../../core/general_widgets/g_widget_app_bar.dart';
import '../../../generated/l10n.dart';
import '../widgets/noti_widgets/noti_widget_card.dart';

class NotiScreen extends StatelessWidget {
  const NotiScreen({super.key});
  static const route = '/NotiScreen';

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return GWidgetAppBar(
        title: S.of(context).Notifications,
        widget: Container(
          color: isLight ? Colors.white : Colors.white10,
          child: ListView(
              children: List.generate(12, (index) => NotiWidgetCard())),
        ));
  }
}
