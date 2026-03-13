import 'package:flutter/material.dart';
import 'package:super_app/features/property/data/models/prop_detail_model/agent.dart';

import '../../../../../configs/app_colors.dart';
import '../../../../../configs/app_font_style.dart';
import '../../../../../core/general_widgets/g_widget_divider.dart';

class AgentDWidgetTitle extends StatelessWidget {
  const AgentDWidgetTitle({super.key, required this.agent});
  final Agent agent;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return Column(
      children: [
        SizedBox(height: 40),
        Container(
          padding: EdgeInsets.all(15),
          width: double.infinity,
          child: Row(
            children: [
              InkWell(
                onTap: () => Navigator.pop(context),
                child: Icon(
                  Icons.arrow_back,
                  color: isLight ? Colors.black : Colors.white,
                  size: 25,
                ),
              ),
              SizedBox(width: 20),
              CircleAvatar(
                  backgroundColor: Colors.white38,
                  radius: 29,
                  backgroundImage: agent.image == null
                      ? null
                      : NetworkImage('${agent.image}'),
                  child: agent.image == null
                      ? Icon(Icons.person,
                          color: isLight ? AppColors.primary : Colors.white)
                      : null),
              SizedBox(width: 15),
              Text(agent.name ?? '',
                  style: AppFontStyle(fontSize: 20).getFontStyle()),
            ],
          ),
        ),
        GWidgetDivider()
      ],
    );
  }
}
