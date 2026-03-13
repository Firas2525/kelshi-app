import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/core/general_widgets/g_widget_prop_grid.dart';
import 'package:super_app/features/home/data/models/prop_model/prop_model.dart';
import 'package:super_app/features/home/domain/usecases/get_prop_list_uc.dart';
import 'package:super_app/features/property/data/models/prop_detail_model/agent.dart';
import 'package:super_app/features/property/presentation/controller/prop_bloc.dart';

import 'agent_d_widget_title.dart';

class AgentDetailBody extends StatefulWidget {
  const AgentDetailBody(
      {super.key,
      required this.agent,
      required this.isLoading,
      required this.propList});
  final Agent agent;
  final List<PropModel> propList;
  final bool isLoading;

  @override
  State<AgentDetailBody> createState() => _AgentDetailBodyState();
}

class _AgentDetailBodyState extends State<AgentDetailBody> {
  @override
  void initState() {
    context.read<PropBloc>().add(GetPropListAgentEvent(
        getPropParamters: GetPropParamters(
            agentID: widget.agent.id.toString(),
            paramsModel: context.read<PropBloc>().state.propParamsModel)));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Column(
        children: [
          AgentDWidgetTitle(
            agent: widget.agent,
          ),
          SizedBox(height: 10),
          Expanded(
              child: GWidgetPropGrid(
                  isScroll: true,
                  propList: widget.propList,
                  isLoading: widget.isLoading)),
        ],
      ),
    );
  }
}
