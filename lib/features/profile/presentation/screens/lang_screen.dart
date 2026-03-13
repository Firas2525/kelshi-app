import 'package:flutter/material.dart';
import 'package:super_app/configs/app_font_style.dart';
import 'package:super_app/core/general_widgets/g_widget_app_bar.dart';
import 'package:super_app/core/general_widgets/g_widget_button.dart';
import 'package:super_app/features/user/presentation/screens/splash_scr.dart';
import '../../../../configs/app_colors.dart';
import '../../../../configs/app_locale.dart';
import '../../../../core/general_widgets/g_widget_restart.dart';
import '../../../../core/utils/assets_manager.dart';
import '../../../../generated/l10n.dart';
import '../widgets/profile_widgets/profile_widget_card.dart';

class LangScreen extends StatefulWidget {
  const LangScreen({super.key});
  static const route = '/LangScreen';

  @override
  State<LangScreen> createState() => _LangScreenState();
}

class _LangScreenState extends State<LangScreen> {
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
                ? _LangBody()
                : colorSystem
                    ? _ColorSystem()
                    : Column(
                        children: [
                          ProfileWidgetCard(
                              text: S.of(context).Languages,
                              imgPath: ImgAsset.global,
                              onNavi: () {
                                setState(() {
                                  isLang = true;
                                });
                              }),
                          SizedBox(height: 10),
                          ProfileWidgetCard(
                              text: S.of(context).colorsystem,
                              imgPath: ImgAsset.sun,
                              onNavi: () {
                                setState(() {
                                  colorSystem = true;
                                });
                              }),
                        ],
                      ),
          ),
        ));
  }
}

class _LangBody extends StatelessWidget {
  const _LangBody();

  @override
  Widget build(BuildContext context) {
    final localeController = LocaleControllerProvider.of(context);
    final langCode = localeController.locale.languageCode;
    return Column(
      children: [
        _OptionWidget(
          isPicked: langCode == 'en',
          text: 'English',
          onPick: () async {
            if (langCode != 'en') {
              final bool isRestart = await showRestartAlert(context);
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
        _OptionWidget(
          isPicked: langCode == 'ar',
          text: 'اللغة العربية',
          onPick: () async {
            if (langCode != 'ar') {
              final bool isRestart = await showRestartAlert(context);
              if (isRestart) {
                localeController.toggleLanguage();
                RestartWidget.restartApp(context);
                await Navigator.pushNamedAndRemoveUntil(
                    context, SplashScr.route, (route) => false);
              }
            }
          },
        )
      ],
    );
  }
}

Future<bool> showRestartAlert(BuildContext context) async {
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
          // ElevatedButton(
          //   style: ElevatedButton.styleFrom(
          //     backgroundColor: AppColors.primary,
          //     shape: RoundedRectangleBorder(
          //       borderRadius: BorderRadius.circular(12),
          //     ),
          //   ),
          //   onPressed: () => Navigator.of(ctx).pop(true),
          //   child: const Text("موافق", style: TextStyle(color: Colors.white)),
          // ),
        ],
      );
    },
  );

  return result ?? false; // default false لو المستخدم ما اختارش حاجة
}

class _ColorSystem extends StatelessWidget {
  const _ColorSystem();

  @override
  Widget build(BuildContext context) {
    final controller = ThemeControllerProvider.of(context);
    final isLight = controller.isLight;
    return Column(
      children: [
        _OptionWidget(
          isPicked: isLight,
          text: S.of(context).lightmode,
          onPick: () {
            if (!isLight) {
              controller.toggle();
            }
          },
        ),
        SizedBox(height: 20),
        _OptionWidget(
          isPicked: !isLight,
          text: S.of(context).darkmode,
          onPick: () {
            if (isLight) {
              controller.toggle();
            }
          },
        )
      ],
    );
  }
}

class _OptionWidget extends StatelessWidget {
  const _OptionWidget(
      {required this.text, required this.isPicked, required this.onPick});
  final String text;
  final bool isPicked;
  final Function() onPick;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return InkWell(
      onTap: onPick,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 16, horizontal: 10),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: isLight ? Colors.white : Colors.white12,
            border: Border.all(
              width: 0.6,
              color: isLight ? AppColors.primary : Colors.white30,
            )),
        child: Row(
          children: [
            CircleAvatar(
              radius: 12,
              backgroundColor: isPicked ? AppColors.primary : Colors.grey,
              child: CircleAvatar(
                radius: 11,
                backgroundColor: isLight
                    ? Colors.white
                    : isPicked
                        ? null
                        : Colors.white12,
                child: isPicked
                    ? CircleAvatar(
                        radius: 6.5,
                        backgroundColor: AppColors.primary,
                      )
                    : null,
              ),
            ),
            SizedBox(width: 8),
            Text(text, style: AppFontStyle(fontSize: 16).getFontStyle()),
          ],
        ),
      ),
    );
  }
}
