import 'package:flutter/material.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/configs/app_font_style.dart';

class UserWidgetAuth extends StatelessWidget {
  const UserWidgetAuth(
      {super.key, required this.title, required this.body, this.unserTitle});
  final String title;
  final Widget? unserTitle;
  final Widget body;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(25),
          child: Column(
            children: [
              SizedBox(
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 45),
                   Navigator.of(context).canPop()? InkWell(
                      onTap: () => Navigator.pop(context),
                      child: CircleAvatar(
                        backgroundColor: isLight
                            ? Colors.black.withValues(alpha: 0.1)
                            : Colors.white.withValues(alpha: 0.1),
                        radius: 25,
                        child: Icon(Icons.arrow_back,
                            color: isLight
                                ? Colors.black.withValues(alpha: 0.8)
                                : Colors.white.withValues(alpha: 0.8)),
                      ),
                    ):Container(),
                    SizedBox(height: 24),
                    Text(title,
                        style: AppFontStyle(
                                fontWeight: FontWeight.bold, fontSize: 24)
                            .getFontStyle()),
                    if (unserTitle != null) unserTitle!,
                    SizedBox(height: 25),
                  ],
                ),
              ),
              body
            ],
          )),
    );
  }
}
