import 'package:flutter/material.dart';
import 'package:super_app/app.dart';
import '../../configs/app_colors.dart';

class GWidgetAppBarIcon extends StatelessWidget {
  const GWidgetAppBarIcon(
      {super.key,
      required this.imgAsset,
      required this.title,
      required this.body,
      this.bottomWidget,
      this.networkImg});
  final String imgAsset;
  final String? networkImg;
  final Widget title;
  final Widget? bottomWidget;
  final Widget body;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Column(
        children: [
          // SizedBox(height: 20),
          Container(
            padding: bottomWidget == null
                ? EdgeInsets.all(20)
                : EdgeInsets.only(left: 20, top: 20, right: 20),
            decoration: BoxDecoration(
                border: Border(
                    bottom: BorderSide(
                        color: isLight ? Colors.black54 : Colors.white54,
                        width: 0.5))),
            child: Column(
              children: [
                Row(
                  children: [
                    if (App.userModel.token != null)
                      CircleAvatar(
                        radius: 29,
                        backgroundColor: Colors.white,
                        child: CircleAvatar(
                            radius: 28.5,
                            backgroundColor: isLight
                                ? Colors.white
                                : Theme.of(context).scaffoldBackgroundColor,
                            backgroundImage: networkImg == null
                                ? null
                                : NetworkImage(networkImg!),
                            child: networkImg == null
                                ? Image.asset(
                                    imgAsset,
                                    width: 30,
                                    color: isLight
                                        ? AppColors.primary
                                        : Colors.white,
                                    fit: BoxFit.contain,
                                  )
                                : null),
                      ),
                    SizedBox(width: 10),
                    title
                  ],
                ),
                if (bottomWidget != null) bottomWidget!
              ],
            ),
          ),
          Expanded(child: body)
        ],
      ),
    );
  }
}
