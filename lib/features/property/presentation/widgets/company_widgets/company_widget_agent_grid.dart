import 'package:flutter/material.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/configs/app_font_style.dart';

import '../../../../../core/general_widgets/g_widget_loading.dart';
import '../../../../../generated/l10n.dart';
import '../../../data/models/prop_detail_model/agent.dart';
import '../../screens/agent_detail_scr.dart';

class CompanyWidgetAgentGrid extends StatelessWidget {
  const CompanyWidgetAgentGrid(
      {super.key, required this.agents, required this.isLoading, this.search});
  final List<Agent> agents;
  final String? search;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    List<Agent> updatedAgents = List.from(agents);
    if (search != null) {
      updatedAgents.removeWhere((element) {
        return (element.name?.contains(search!) ?? false) == false;
      });
    }
    return GWidgetLoading(
      isLoading: isLoading,
      body: Padding(
        padding: EdgeInsets.only(left: 5, right: 5, bottom: 10),
        child: updatedAgents.isEmpty
            ? Text(S.of(context).NoAgentsYet,
                style: AppFontStyle(color: Colors.white54, fontSize: 15)
                    .getFontStyle())
            : GridView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                padding: const EdgeInsets.all(10),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 15,
                    childAspectRatio: 1.8),
                itemCount: updatedAgents.length,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () async {
                      await Navigator.pushNamed(context, AgentDetailScr.route,
                          arguments:
                              AgentDetailArgu(agent: updatedAgents[index])
                                  .toArgu());
                    },
                    child: Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                          color: isLight ? Colors.white : Colors.white12,
                          borderRadius: BorderRadius.circular(5)),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.white38,
                            radius: 26,
                            backgroundImage: updatedAgents[index].image == null
                                ? null
                                : NetworkImage(updatedAgents[index].image!),
                            child: updatedAgents[index].image == null
                                ? Icon(Icons.person,
                                    color: isLight
                                        ? AppColors.primary
                                        : Colors.white)
                                : null,
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Flexible(
                                  child: Text(updatedAgents[index].name ?? '',
                                      style: AppFontStyle(
                                              fontSize: 12.9,
                                              fontWeight: FontWeight.w500)
                                          .getFontStyle()),
                                ),
                                SizedBox(height: 4),
                                Text(
                                    S.of(context).ForSale +
                                        ' ${updatedAgents[index].countPropertiesForSale ?? 0}\n' +
                                        S.of(context).ForRent +
                                        '${updatedAgents[index].countPropertiesForRent ?? 0}',
                                    style: AppFontStyle(
                                            color: AppColors.primary,
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500)
                                        .getFontStyle()),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
