import 'package:flutter/material.dart';
import 'package:super_app/configs/app_colors.dart';
import '../../../../../configs/app_font_style.dart';
import '../../../../../core/general_widgets/g_widget_divider.dart';
import '../../../../../generated/l10n.dart';

class CompanyWidgetTitle extends StatelessWidget {
  const CompanyWidgetTitle({super.key});

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return Column(
      children: [
        SizedBox(height: 20),
        Padding(
          padding: EdgeInsets.all(20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: () => Navigator.pop(context),
                child: Icon(
                  Icons.arrow_back,
                  color: isLight ? Colors.black : Colors.white,
                  size: 25,
                ),
              ),
              Text(S.of(context).BrokerInformation,
                  style: AppFontStyle(fontSize: 15).getFontStyle()),
              SizedBox()
            ],
          ),
        ),
        GWidgetDivider(),
      ],
    );
  }
}
