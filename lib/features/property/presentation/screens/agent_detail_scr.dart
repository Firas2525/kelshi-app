import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/features/property/presentation/controller/prop_bloc.dart';
import '../../../../core/services/services_locator.dart';
import '../../../../core/utils/enums.dart';
import '../../data/models/prop_detail_model/agent.dart';
import '../widgets/agent_detail_widgets/agent_detail_body.dart';

class AgentDetailScr extends StatelessWidget {
  const AgentDetailScr({super.key});
  static const route = '/AgentDetailScr';

  @override
  Widget build(BuildContext context) {
    final data =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    AgentDetailArgu arguments = AgentDetailArgu(agent: Agent());
    if (data != null) {
      arguments = AgentDetailArgu.fromArgu(data);
    }

    return BlocProvider(
      create: (context) => sl<PropBloc>(),
      child: BlocBuilder<PropBloc, PropState>(builder: (context, state) {
        return AgentDetailBody(
          agent: arguments.agent,
          propList: state.propList,
          isLoading: state.objectRequestState == RequestState.loading,
        );
      }),
    );
  }
}

class AgentDetailArgu extends Equatable {
  final Agent agent;

  const AgentDetailArgu({required this.agent});

  factory AgentDetailArgu.fromArgu(Map<String, dynamic> argu) =>
      AgentDetailArgu(agent: argu['agent']);

  Map<String, dynamic> toArgu() => {'agent': agent};

  @override
  List<Object?> get props => [agent];
}
