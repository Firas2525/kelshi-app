import 'package:flutter/material.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../generated/l10n.dart';
import 'settings_widget_option.dart';

class SettingsWidgetColorSystem extends StatelessWidget {
  const SettingsWidgetColorSystem({super.key, this.isRow = false});
  final bool isRow;

  @override
  Widget build(BuildContext context) {
    final controller = ThemeControllerProvider.of(context);
    final isLight = controller.isLight;
    return isRow
        ? Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: list(
                context: context,
                controller: controller,
                isLight: isLight,
                isRow: isRow),
          )
        : Column(
            children: list(
                context: context,
                controller: controller,
                isLight: isLight,
                isRow: isRow),
          );
  }
}

List<Widget> list(
        {required BuildContext context,
        required bool isLight,
        required ThemeController controller,
        required bool isRow}) =>
    isRow
        ? [
            Expanded(
              child: SettingsWidgetOption(
                isPicked: isLight,
                text: S.of(context).lightmode,
                onPick: () {
                  if (!isLight) {
                    controller.toggle();
                  }
                },
              ),
            ),
            if (isRow) SizedBox(width: 8),
            Expanded(
              child: SettingsWidgetOption(
                isPicked: !isLight,
                text: S.of(context).darkmode,
                onPick: () {
                  if (isLight) {
                    controller.toggle();
                  }
                },
              ),
            )
          ]
        : [
            SettingsWidgetOption(
              isPicked: isLight,
              text: S.of(context).lightmode,
              onPick: () {
                if (!isLight) {
                  controller.toggle();
                }
              },
            ),
            SizedBox(height: 20),
            SettingsWidgetOption(
              isPicked: !isLight,
              text: S.of(context).darkmode,
              onPick: () {
                if (isLight) {
                  controller.toggle();
                }
              },
            )
          ];
